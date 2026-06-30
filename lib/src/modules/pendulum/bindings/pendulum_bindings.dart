import 'package:bubble_level_app/src/modules/pendulum/controllers/pendulum_controller.dart';
import 'package:get/get.dart';

class PendulumBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PendulumController>(() => PendulumController());
  }
}
