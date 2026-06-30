import 'dart:math';
import 'package:get/get.dart';

class PendulumController extends GetxController {
  // Pendulum length in meters (range 0.1 to 2.0)
  var length = 1.0.obs;

  // Gravity constant
  final double g = 9.81;

  // Calculate period: T = 2 * pi * sqrt(L / g)
  double get period => 2 * pi * sqrt(length.value / g);

  void updateLength(double value) {
    length.value = value;
  }

  void goBack() {
    Get.back();
  }
}
