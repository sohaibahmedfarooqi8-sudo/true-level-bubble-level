import 'package:bubble_level_app/src/routes/app_routes.dart';
import 'package:get/get.dart';
import '../model/feature_model.dart';

class HomeController extends GetxController {
  final mainFeatures = <FeatureModel>[
    FeatureModel(
      title: 'Bubble\nLevel',
      subtitle: 'Measure and align surfaces with an accurate Bubble Level',
      iconPath: 'asset/images/Rectangle_1.png',
    ),
    FeatureModel(
      title: 'plumb-level',
      subtitle: 'Accurate vertical alignment tool',
      iconPath: 'asset/images/plumb_level.png',
    ),
    FeatureModel(
      title: 'Protractor',
      subtitle: 'Quickly measure angles with precision',
      iconPath: 'asset/images/protractor.png',
      iconHeight: 10,
      iconWidth: 10,
    ),
  ].obs;

  final otherFeatures = <FeatureModel>[
    FeatureModel(title: 'Ruler', iconPath: 'asset/images/ruler.png'),
    FeatureModel(
      title: 'light-meter',
      iconPath: 'asset/images/light_meter.png',
    ),
    FeatureModel(title: 'Altitude', iconPath: 'asset/images/altitude.png'),
    FeatureModel(title: 'Pendulum', iconPath: 'asset/images/pendulume.png'),
    FeatureModel(
      title: 'laser-level',
      iconPath: 'asset/images/laser_level.png',
      isPro: true,
    ),
    FeatureModel(title: 'Notes', iconPath: 'asset/images/notes.png'),
  ].obs;

  void navigateToFeature(FeatureModel feature) {
    // ✅ No timer call here anymore — AppNavigationAdObserver's
    // routingCallback (in main.dart) handles showing the ad
    // automatically on every navigation, with no per-screen code needed.

    final normalizedTitle = feature.title
        .replaceAll('\n', ' ')
        .trim()
        .toLowerCase();

    if (normalizedTitle == 'notes') {
      Get.toNamed(AppRoutes.notes);
    } else if (normalizedTitle == 'ruler') {
      Get.toNamed(AppRoutes.ruler);
    } else if (normalizedTitle == 'altitude') {
      Get.toNamed(AppRoutes.altitude);
    } else if (normalizedTitle == 'pendulum') {
      Get.toNamed(AppRoutes.pendulum);
    } else if (normalizedTitle == 'bubble level') {
      Get.toNamed(AppRoutes.bubbleLevel);
    } else if (normalizedTitle == 'plumb-level') {
      Get.toNamed(AppRoutes.plumblevel);
    } else if (normalizedTitle == 'protractor') {
      Get.toNamed(AppRoutes.protractor);
    } else if (normalizedTitle == 'light-meter') {
      Get.toNamed(AppRoutes.lightMeter);
    } else if (normalizedTitle == 'laser-level') {
      Get.toNamed(AppRoutes.laserLevel);
    } else {
      print('No specific route mapping for: ${feature.title}');
    }
  }

  void openPro() {
    Get.toNamed(AppRoutes.pro);
  }

  void openMenu() {
    Get.toNamed(AppRoutes.menu);
  }
}
