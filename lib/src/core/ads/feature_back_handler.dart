import 'package:get/get.dart';
import 'interstitial_ads/interstitial_ad_service.dart';

/// Shared back-navigation handler for all feature screens.
/// Use this instead of calling Get.back() directly from any feature
/// screen's back button, so the timer-ad check lives in one place.
class FeatureBackHandler {
  FeatureBackHandler._();

  static void goBack() {
    if (!Get.isRegistered<InterstitialAdService>()) {
      Get.back();
      return;
    }

    Get.find<InterstitialAdService>().handleFeatureScreenExit(() {
      Get.back();
    });
  }
}
