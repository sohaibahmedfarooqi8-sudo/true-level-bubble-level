import 'dart:async';

import 'package:get/get.dart';

import '../../../core/ads/interstitial_ads/interstitial_ad_service.dart';
import '../../../core/ads/interstitial_ads/interstitial_screen.dart';
import '../../../routes/app_routes.dart';

class SplashController extends GetxController {
  final RxDouble progress = 0.0.obs;

  static const int _durationMs = 3000;
  static const int _tickMs = 30;

  Timer? _timer;

  bool _navigated = false;

  @override
  void onInit() {
    super.onInit();
    _startProgress();
  }

  void _startProgress() {
    _timer = Timer.periodic(const Duration(milliseconds: _tickMs), (
      timer,
    ) async {
      final increment = _tickMs / _durationMs;

      if (progress.value >= 1.0) {
        progress.value = 1.0;

        timer.cancel();

        await _showSplashAdAndWait();

        _goNext();

        return;
      }

      progress.value += increment;
    });
  }

  Future<void> _showSplashAdAndWait() async {
    if (!Get.isRegistered<InterstitialAdService>()) return;

    final adService = Get.find<InterstitialAdService>();

    // Give the ad a moment to finish loading if it hasn't already.
    const loadTimeout = Duration(seconds: 2);
    final loadStopwatch = Stopwatch()..start();
    while (!adService.isAdReady && loadStopwatch.elapsed < loadTimeout) {
      await Future.delayed(const Duration(milliseconds: 100));
    }

    if (!adService.isAdReady) return; // nothing loaded in time, skip ad

    adService.showNavigationAd(InterstitialScreen.splash);

    // Wait for it to actually appear, then wait for it to be dismissed,
    // so onboarding doesn't navigate in underneath the ad.
    const showTimeout = Duration(seconds: 5);
    final showStopwatch = Stopwatch()..start();

    while (!adService.isShowingAd && showStopwatch.elapsed < showTimeout) {
      await Future.delayed(const Duration(milliseconds: 100));
    }
    while (adService.isShowingAd && showStopwatch.elapsed < showTimeout) {
      await Future.delayed(const Duration(milliseconds: 100));
    }
  }

  void _goNext() {
    if (_navigated) return;

    _navigated = true;

    Get.offAllNamed(AppRoutes.onboarding);
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

  /// Percentage string e.g. "73%"
  String get percentText => '${(progress.value * 100).toInt()}%';
}
