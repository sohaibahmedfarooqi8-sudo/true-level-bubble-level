import 'dart:async';
import 'dart:math';
import 'package:get/get.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'package:vibration/vibration.dart';

class PlumbLevelController extends GetxController {
  final RxDouble deviationAngle = 0.0.obs;

  // How close to 0° still counts as "centered" for color + vibration.
  // The displayed number is NOT affected by this — it stays exact.
  static const double centerTolerance = 2.0;

  bool _wasCentered = false;

  // Smoothed value we keep updating gradually instead of jumping
  // directly to each new raw reading — this removes the jitter.
  double _smoothedAngle = 0.0;

  // How much the new reading influences the smoothed value.
  // Lower = smoother but slower to respond. Higher = snappier but jumpier.
  static const double smoothingFactor = 0.15;

  StreamSubscription<AccelerometerEvent>? _accelerometerSubscription;

  @override
  void onInit() {
    super.onInit();

    _accelerometerSubscription = accelerometerEventStream().listen((
      AccelerometerEvent event,
    ) {
      double angleInRadians = atan2(event.x, event.y);
      double rawAngle = angleInRadians * (180 / pi);

      // Low-pass filter: blend old smoothed value with new raw reading.
      // Each frame moves only a small step toward the real value,
      // instead of snapping there instantly — this is what makes the
      // line/ball glide smoothly instead of jittering.
      _smoothedAngle =
          _smoothedAngle + (rawAngle - _smoothedAngle) * smoothingFactor;

      deviationAngle.value = _smoothedAngle;

      _checkCenterVibration(_smoothedAngle);
    });
  }

  void _checkCenterVibration(double angle) {
    // Wider zone now — anything within ±2° counts as centered
    // for color + vibration purposes only.
    bool isCenteredNow = angle.abs() <= centerTolerance;

    if (isCenteredNow && !_wasCentered) {
      Vibration.vibrate(duration: 150); // increased from 80ms
    }

    _wasCentered = isCenteredNow;
  }

  @override
  void onClose() {
    _accelerometerSubscription?.cancel();
    super.onClose();
  }
}
