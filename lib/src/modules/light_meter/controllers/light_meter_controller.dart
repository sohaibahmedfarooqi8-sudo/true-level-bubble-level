import 'dart:async';

import 'package:bubble_level_app/src/modules/light_meter/services/light_meter_services.dart';
import 'package:get/get.dart';

class LightMeterController extends GetxController {
  final LightSensorService _sensorService = LightSensorService();

  final RxDouble luxValue = 0.0.obs;

  static const double _degToRad = 3.14159265 / 180;

  // ✅ Rotation values now sweep the needle through the TOP of the arc
  // (left -> up -> right), instead of the bottom (left -> down -> right)
  // which was the actual bug — the gauge's visible dial only exists in
  // the upper half, so the needle must travel through -90° (up), not
  // +90° (down), to stay within the visible arc area.
  static const double _rotationAtZeroLuxDeg =
      -40.3; // needle visually points LEFT
  static const double _rotationAtMaxLuxDeg =
      139.7; // needle visually points RIGHT

  final RxDouble needleAngle = (-40.3 * (3.14159265 / 180)).obs;

  final RxString lightLevelHint =
      'Measures ambient light in lux in real time.'.obs;

  StreamSubscription<double>? _subscription;

  static const double _dimThreshold = 50;
  static const double _brightThreshold = 1000;

  @override
  void onInit() {
    super.onInit();
    _listenLightSensor();
  }

  void _listenLightSensor() {
    _subscription = _sensorService.lightStream.listen((lux) {
      luxValue.value = lux;

      final normalized = (lux / 1000).clamp(0.0, 1.0);

      // ✅ Linear sweep from -40.3° (left) to 139.7° (right) — this
      // corresponds to the needle's VISUAL direction sweeping from
      // 180° (left) through -90° (up/top of arc) to 0° (right),
      // which is the path that actually stays inside the visible dial.
      final rotationDeg =
          _rotationAtZeroLuxDeg +
          (normalized * (_rotationAtMaxLuxDeg - _rotationAtZeroLuxDeg));

      needleAngle.value = rotationDeg * _degToRad;

      _updateHintText(lux);
    });
  }

  void _updateHintText(double lux) {
    if (lux < _dimThreshold) {
      lightLevelHint.value = 'Dim — low ambient light detected.';
    } else if (lux < _brightThreshold) {
      lightLevelHint.value = 'Normal — comfortable ambient light.';
    } else {
      lightLevelHint.value = 'Bright — high ambient light detected.';
    }
  }

  @override
  void onClose() {
    _subscription?.cancel();
    super.onClose();
  }
}
