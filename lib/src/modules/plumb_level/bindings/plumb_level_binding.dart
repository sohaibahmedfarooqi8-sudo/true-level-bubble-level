import 'package:get/get.dart';
import 'package:bubble_level_app/src/modules/plumb_level/controllers/plumb_level_controller.dart';

class PlumbLevelBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PlumbLevelController>(() => PlumbLevelController());
  }
}
