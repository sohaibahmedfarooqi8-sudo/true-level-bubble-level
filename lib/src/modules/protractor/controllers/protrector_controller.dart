import 'dart:math';
import 'package:get/get.dart';

class ProtractorController extends GetxController {
  // ✅ starts at 90° now, matching the dial's top mark, instead of defaulting to 0
  final RxDouble currentAngle = 90.0.obs;

  static const double fillStartAngle = 90.0;

  void updateAngleFromDrag(double dx, double dy) {
    double radians = atan2(dy, dx);
    double degrees = radians * (180 / pi);

    // ✅ Rotate by +180° so our math's "0°" (right side) lines up with
    // the dial image's printed "0°" (left side). This single offset
    // fixes the entire mismatch between drag math and the printed numbers.
    double adjusted = (degrees + 180 + 360) % 360;

    currentAngle.value = adjusted;
  }
}
