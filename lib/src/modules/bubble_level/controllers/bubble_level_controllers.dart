import 'dart:async';
import 'package:get/get.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'package:vibration/vibration.dart';

class BubbleLevelController extends GetxController {
  // Filtered sensor values for smooth movement
  var x = 0.0.obs;
  var y = 0.0.obs;
  var z = 0.0.obs;

  // Calibration offsets
  var xOffset = 0.0.obs;
  var yOffset = 0.0.obs;

  // UI States
  var isFrozen = false.obs;

  // True when the ball is sitting in the exact center (level). Drives the
  // green background effect in the widget and fires a one-shot vibration
  // on the moment it becomes true. Uses the same 0.2 threshold as
  // hintText's existing "Flat" check below, just exposed separately so
  // the widget can react to it directly instead of string-matching.
  var isCentered = false.obs;
  static const double _centerThreshold = 0.2;

  StreamSubscription? _accelerometerSubscription;

  // Smoothing factor (Low-pass filter): 0.1 is very smooth, 1.0 is raw data
  final double smoothingFactor = 0.15;

  @override
  void onInit() {
    super.onInit();
    _startListening();
  }

  void _startListening() {
    _accelerometerSubscription = accelerometerEvents.listen((
      AccelerometerEvent event,
    ) {
      if (!isFrozen.value) {
        // Apply Low-pass filter for smooth movement
        // NewValue = (OldValue * (1 - Factor)) + (RawValue * Factor)
        x.value =
            (x.value * (1 - smoothingFactor)) +
            ((event.x - xOffset.value) * smoothingFactor);
        y.value =
            (y.value * (1 - smoothingFactor)) +
            ((event.y - yOffset.value) * smoothingFactor);
        z.value =
            (z.value * (1 - smoothingFactor)) + (event.z * smoothingFactor);

        _checkCentered();
      }
    });
  }

  /// Updates [isCentered] and fires a single vibration the moment the
  /// ball BECOMES centered (not on every frame while it stays there).
  void _checkCentered() {
    final nowCentered =
        x.value.abs() < _centerThreshold && y.value.abs() < _centerThreshold;

    if (nowCentered && !isCentered.value) {
      Vibration.vibrate(duration: 250);
    }
    isCentered.value = nowCentered;
  }

  void calibrate() {
    // Current raw values become the new zero
    // We use a temporary listener or current values to set offsets
    xOffset.value = x.value + xOffset.value;
    yOffset.value = y.value + yOffset.value;
  }

  void toggleFreeze() {
    isFrozen.value = !isFrozen.value;
  }

  String get hintText {
    if (x.value.abs() < 0.2 && y.value.abs() < 0.2) {
      return 'Flat';
    } else if (x.value.abs() > y.value.abs()) {
      return x.value > 0 ? 'Left' : 'Right';
    } else {
      return y.value > 0 ? 'Down' : 'Up';
    }
  }

  @override
  void onClose() {
    _accelerometerSubscription?.cancel();
    super.onClose();
  }

  void goBack() => Get.back();
}
