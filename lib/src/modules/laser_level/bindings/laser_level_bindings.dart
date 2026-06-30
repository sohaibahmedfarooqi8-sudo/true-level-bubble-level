import 'package:get/get.dart';
import 'package:bubble_level_app/src/modules/bubble_level/controllers/bubble_level_controllers.dart';
import '../controllers/laser_level_controllers.dart';

class LaserLevelBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LaserLevelController>(() => LaserLevelController());

    // The bullseye ball on this screen reuses the standalone Bubble
    // Level feature's own controller -- its simple raw-x/y low-pass
    // filter already feels right, so rather than maintaining a second,
    // separate implementation of the same thing, this screen just
    // embeds the real one. lazyPut means its accelerometer listener
    // only starts once something on this screen actually reads it.
    Get.lazyPut<BubbleLevelController>(() => BubbleLevelController());
  }
}