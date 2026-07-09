import 'package:bubble_level_app/src/core/ads/interstitial_ads/interstitial_screen.dart';
import 'package:get/get.dart';
import 'package:bubble_level_app/src/routes/app_routes.dart';
import 'interstitial_ads/interstitial_ad_service.dart';

class AppNavigationAdObserver {
  AppNavigationAdObserver._();

  static const Set<String> _excludedRoutes = {
    AppRoutes.pro,
    AppRoutes.menu,
    AppRoutes.laserLevel,
  };

  static const Set<String> _featureRoutes = {
    AppRoutes.bubbleLevel,
    AppRoutes.plumblevel,
    AppRoutes.protractor,
    AppRoutes.ruler,
    AppRoutes.altitude,
    AppRoutes.pendulum,
    AppRoutes.lightMeter,
    AppRoutes.notes,
  };

  static void onRouteChanged(Routing? routing) {
    if (routing == null) return;
    if (routing.isBack == true) return;
    if (Get.isDialogOpen == true) return;

    final destinationRoute = routing.current;
    if (_excludedRoutes.contains(destinationRoute)) return;

    if (!Get.isRegistered<InterstitialAdService>()) return;
    final service = Get.find<InterstitialAdService>();

    switch (destinationRoute) {
      case AppRoutes.splash:
        service.showNavigationAd(InterstitialScreen.splash);
        return;
      case AppRoutes.onboarding:
        service.showNavigationAd(InterstitialScreen.onboarding);
        return;
      case AppRoutes.home:
        service.showNavigationAd(InterstitialScreen.home);
        return;
    }

    if (_featureRoutes.contains(destinationRoute)) {
      service.onFeatureClicked();
    }
  }
}
