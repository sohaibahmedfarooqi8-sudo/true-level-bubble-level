import 'package:bubble_level_app/src/modules/bubble_level/controllers/bubble_level_controllers.dart';
import 'package:get/get.dart';

class BubbleLevelBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BubbleLevelController>(() => BubbleLevelController());
  }
}
