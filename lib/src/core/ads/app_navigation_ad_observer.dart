import 'package:bubble_level_app/src/core/ads/interstitial_screen.dart';
import 'package:get/get.dart';
import 'package:bubble_level_app/src/routes/app_routes.dart';
import 'interstitial_ad_service.dart';

/// Watches every GetX navigation (push) across the whole app and shows
/// a pre-loaded interstitial ad each time a new screen is opened.
///
/// This is registered once on GetMaterialApp's `routingCallback` (see
/// main.dart) -- no individual screen needs to call anything.
class AppNavigationAdObserver {
  AppNavigationAdObserver._();

  /// Routes that should NEVER trigger an interstitial when navigated to.
  static const Set<String> _excludedRoutes = {AppRoutes.pro, AppRoutes.menu};

  /// Pass this directly to `GetMaterialApp(routingCallback: ...)`.
  static void onRouteChanged(Routing? routing) {
    if (routing == null) return;
    if (routing.isBack == true) return;

    final destinationRoute = routing.current;
    if (_excludedRoutes.contains(destinationRoute)) return;

    if (Get.isRegistered<InterstitialAdService>()) {
      final interstitialService = Get.find<InterstitialAdService>();

      switch (destinationRoute) {
        case AppRoutes.splash:
          interstitialService.showIfReady(InterstitialScreen.splash);
          break;

        case AppRoutes.onboarding:
          interstitialService.showIfReady(InterstitialScreen.onboarding);
          break;

        case AppRoutes.home:
          interstitialService.showIfReady(InterstitialScreen.home);
          break;

        default:
          interstitialService.showIfReady(InterstitialScreen.other);
          break;
      }
    }
  }
}
