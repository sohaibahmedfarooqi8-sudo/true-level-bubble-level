import 'package:get/get.dart';
import '../controllers/ruler_controller.dart';

class RulerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RulerController>(() => RulerController());
  }
}
