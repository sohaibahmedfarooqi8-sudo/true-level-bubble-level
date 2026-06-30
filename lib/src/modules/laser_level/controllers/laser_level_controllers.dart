import 'dart:async';
import 'dart:math' as math;
import 'package:get/get.dart';
import 'package:camera/camera.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:vibration/vibration.dart';

class LaserLevelController extends GetxController {
  // Within this many degrees of 0,0 counts as "centered" / level.
  static const double _centerThreshold = 1.5;

  // How much each new sensor reading influences the displayed value.
  // Lower = smoother but slightly slower to respond; higher = snappier
  // but more jittery. 0.12 is steady without feeling sluggish.
  static const double _smoothingFactor = 0.12;

  // ---- Raw tilt values (degrees) -- drives the rotating crosshair lines.
  // NOTE: the bullseye ball no longer reads these -- it now gets its
  // position directly from BubbleLevelController (the standalone Bubble
  // Level feature's own controller, embedded into this screen), since
  // that controller's simple raw-x/y approach already feels right and
  // there's no point maintaining a second, separate implementation. ----
  final pitch = 0.0.obs; // forward/backward tilt
  final roll = 0.0.obs; // left/right tilt

  // ---- Calibration offsets (subtracted from raw sensor values) ----
  double _pitchOffset = 0.0;
  double _rollOffset = 0.0;

  // The app is always portrait-locked (see main.dart's
  // SystemChrome.setPreferredOrientations), so the accelerometer's x/y
  // axes always map onto the screen the same way -- no remapping for
  // landscape is ever needed. This used to be handled by a
  // NativeDeviceOrientationReader + debounce logic, but that sensor-based
  // detector could report "landscape" purely from how the phone was
  // physically tilted (exactly the normal way this feature is held),
  // even though the UI itself never actually rotates. That false signal
  // was flipping the axis remap back and forth on its own, which is
  // what made the lines spin in place while the phone sat still. Since
  // the orientation genuinely never changes here, there's nothing to
  // track or debounce -- removing it removes the bug.

  // ---- Screen state ----
  final isBubbleMode = false.obs; // false = laser crosshair, true = bullseye
  final isFrozen = false.obs;
  final isCameraReady = false.obs;
  final isCentered = false.obs; // true when lines are dead-center -> vibrate once

  CameraController? cameraController;
  StreamSubscription<AccelerometerEvent>? _accelSub;

  @override
  void onInit() {
    super.onInit();
    _setupCamera();
    _listenToSensor();
  }


  Future<void> _setupCamera() async {
    final status = await Permission.camera.request();
    if (!status.isGranted) return;

    final cameras = await availableCameras();
    if (cameras.isEmpty) return;

    final backCamera = cameras.firstWhere(
      (c) => c.lensDirection == CameraLensDirection.back,
      orElse: () => cameras.first,
    );

    cameraController = CameraController(backCamera, ResolutionPreset.medium);
    await cameraController!.initialize();
    isCameraReady.value = true;
  }

  void _listenToSensor() {
    _accelSub = accelerometerEventStream().listen((event) {
      if (isFrozen.value) return; // ignore updates while frozen

      // App is always portrait-locked, so the accelerometer's raw axes
      // already line up with the screen -- no remapping needed.
      final ax = event.x;
      final ay = event.y;
      final az = event.z;

      // Combined pitch/roll formula (standard aviation/robotics
      // convention), NOT two independent atan2(axis, z) calls.
      //
      // The previous approach -- atan2(y, z) for one axis and
      // atan2(x, z) for the other, completely independently -- breaks
      // down whenever BOTH axes are tilted at once (e.g. holding the
      // phone diagonally, or rotating it past 90 degrees): each
      // calculation ignores what the other axis is doing. This formula
      // accounts for all three axes together, so it stays accurate and
      // continuous through the full range of motion, including
      // near-vertical orientations.
      //
      // Axis mapping: the phone's Y axis runs along its length
      // (top edge to bottom edge), so tilting the TOP EDGE down/up
      // shows up as a change in Y. The phone's X axis runs across its
      // width (left edge to right edge), which is the "roll" motion
      // that rotates the cross.
      //
      // ROLL FORMULA -- this needed two properties at once, which is
      // why it went through a couple of wrong versions before this one:
      //
      // 1) Stable near z=0: a plain atan2(x, z) is fine most of the
      //    time, but whenever z drifts near zero (which happens often
      //    while holding the phone upright -- exactly the normal way
      //    this feature gets used), a tiny real-world wobble in z
      //    swings the angle wildly, since atan2's sensitivity blows up
      //    as its second argument approaches zero. That's what caused
      //    the sudden "snap"/jerk during normal use.
      // 2) Full -180..+180 range: using sqrt(y² + z²) as the
      //    denominator (the standard textbook formula) fixes the
      //    stability problem, because the magnitude never approaches
      //    zero unless the phone is exactly edge-on -- but sqrt()'s
      //    result is always positive, which collapses "right-side-up"
      //    and "upside-down" into the same angle whenever x is small,
      //    breaking a full rotation around the phone's own length.
      //
      // The fix: use the SAME stable sqrt(y² + z²) magnitude, but give
      // it the sign of z. That keeps the denominator stable and never
      // near zero (property 1) while still telling atan2 which side of
      // the circle the phone is on (property 2), so roll stays smooth
      // during normal handheld use AND tracks correctly through a full
      // 360-degree spin.
      final rollDenominatorMagnitude = math.sqrt(ay * ay + az * az);
      final rollDenominator =
          az >= 0 ? rollDenominatorMagnitude : -rollDenominatorMagnitude;

      final rawPitch = _radToDeg(math.atan2(ay, az));
      final rawRoll = _radToDeg(math.atan2(ax, rollDenominator));

      final adjustedPitch = rawPitch - _pitchOffset;
      final adjustedRoll = rawRoll - _rollOffset;

      // Unwrap each raw reading relative to the PREVIOUS smoothed value
      // before blending. atan2 only ever returns values between -180
      // and +180 -- so when the phone tilts past that boundary, the raw
      // reading can jump from near +179 to near -179 in a single frame
      // (a ~358 degree jump), even though the phone only moved a tiny
      // amount. This corrects that jump so the smoothing filter always
      // sees the SHORTEST path between two readings, never the long way
      // around the circle.
      final unwrappedPitch = _unwrapAngle(adjustedPitch, pitch.value);
      final unwrappedRoll = _unwrapAngle(adjustedRoll, roll.value);

      // Extra safety net: cap how much the raw reading is allowed to
      // differ from the last displayed value in a single frame. Real
      // hand movement can't physically change the angle by more than a
      // few degrees between two consecutive accelerometer samples
      // (these fire many times per second), so a jump larger than this
      // is sensor noise, not real motion -- clamp it instead of letting
      // it punch through the smoothing filter.
      const maxChangePerFrame = 25.0;
      final cappedPitch = _capChange(unwrappedPitch, pitch.value, maxChangePerFrame);
      final cappedRoll = _capChange(unwrappedRoll, roll.value, maxChangePerFrame);

      // Exponential smoothing: blend the new (unwrapped, capped) reading
      // with the previous displayed value instead of jumping straight to
      // it. This is what removes jerky, hand-tremor jitter and makes the
      // line glide smoothly as the phone moves.
      pitch.value = pitch.value + _smoothingFactor * (cappedPitch - pitch.value);
      roll.value = roll.value + _smoothingFactor * (cappedRoll - roll.value);

      _checkCentered();
    });
  }

  /// Clamps [newValue] so it's never more than [maxDelta] away from
  /// [previousValue] -- a defensive cap against any single-frame sensor
  /// spike that the unwrap/smoothing steps might otherwise let through.
  double _capChange(double newValue, double previousValue, double maxDelta) {
    final delta = (newValue - previousValue).clamp(-maxDelta, maxDelta);
    return previousValue + delta;
  }

  /// Adjusts [newAngle] by +-360 if doing so brings it closer to
  /// [previousAngle] -- correcting for atan2's -180/+180 wraparound so
  /// the smoothing filter always sees the shortest path between two
  /// readings, never a near-360-degree jump.
  double _unwrapAngle(double newAngle, double previousAngle) {
    final difference = newAngle - previousAngle;

    if (difference > 180) {
      return newAngle - 360;
    } else if (difference < -180) {
      return newAngle + 360;
    }
    return newAngle;
  }

  void _checkCentered() {
    final nowCentered =
        pitch.value.abs() <= _centerThreshold && roll.value.abs() <= _centerThreshold;

    // Only vibrate on the moment it BECOMES centered, not every frame while held.
    if (nowCentered && !isCentered.value) {
      Vibration.vibrate(duration: 250);
    }
    isCentered.value = nowCentered;
  }

  double _radToDeg(double rad) => rad * (180 / math.pi);

  /// Locks current reading as the new "zero" / level reference for the
  /// crosshair lines.
  void calibrate() {
    _pitchOffset += pitch.value;
    _rollOffset += roll.value;
    pitch.value = 0.0;
    roll.value = 0.0;
    _checkCentered();
  }

  /// Toggles freeze: when freezing, simply stop updating values (already
  /// handled in the sensor listener above via the early return).
  void toggleFreeze() {
    isFrozen.value = !isFrozen.value;
  }

  /// Switches between laser crosshair view and bullseye/bubble view.
  void toggleBubbleMode() {
    isBubbleMode.value = !isBubbleMode.value;
  }

  @override
  void onClose() {
    _accelSub?.cancel();
    cameraController?.dispose();
    super.onClose();
  }
}