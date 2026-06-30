import 'package:get/get.dart';
import 'package:bubble_level_app/src/modules/protractor/controllers/protrector_controller.dart';

class ProtractorBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProtractorController>(() => ProtractorController());
  }
}
