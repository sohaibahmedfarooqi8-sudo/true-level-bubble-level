import 'package:bubble_level_app/src/core/ads/interstitial_screen.dart';
import 'package:bubble_level_app/src/core/services/remote_config_service.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'ad_constants.dart';

/// Manages interstitial ad loading and display for the whole app.
///
/// Registered once via GetX (see main.dart) and accessed anywhere with
/// `Get.find<InterstitialAdService>()`. Keeps one ad pre-loaded at all
/// times so it's ready to show instantly when navigation happens --
/// loading on-demand would cause a visible delay or a missed ad.
///
/// If [AdConstants.adsEnabled] is false, this service never loads or
/// shows anything -- the route observer calling showIfReady() on every
/// navigation stays completely harmless app-wide.
class InterstitialAdService extends GetxService {
  InterstitialAd? _interstitialAd;
  bool _isLoading = false;
  late final RemoteConfigService _remoteConfig;
  @override
  void onInit() {
    super.onInit();
    _remoteConfig = Get.find<RemoteConfigService>();
    if (AdConstants.adsEnabled) {
      _loadAd();
    }
  }

  void _loadAd() {
    if (_isLoading) return;
    _isLoading = true;

    InterstitialAd.load(
      adUnitId: AdConstants.interstitialAdUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
          _isLoading = false;
          _attachDismissCallback(ad);
        },
        onAdFailedToLoad: (error) {
          _interstitialAd = null;
          _isLoading = false;
        },
      ),
    );
  }

  void _attachDismissCallback(InterstitialAd ad) {
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _interstitialAd = null;
        _loadAd(); // immediately pre-load the next one
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        _interstitialAd = null;
        _loadAd();
      },
    );
  }

  /// Shows the pre-loaded interstitial if one is ready. Safe to call
  /// freely -- if ads are disabled, or no ad is loaded yet, or the
  /// previous one is mid-display, this simply does nothing instead of
  /// blocking navigation.
  void showIfReady(InterstitialScreen screen) {
    if (!AdConstants.adsEnabled) return;

    bool shouldShow = false;

    switch (screen) {
      case InterstitialScreen.splash:
        shouldShow = _remoteConfig.interstitialEnabledSplash;
        break;

      case InterstitialScreen.onboarding:
        shouldShow = _remoteConfig.interstitialEnabledOnboarding;
        break;

      case InterstitialScreen.home:
        shouldShow = _remoteConfig.interstitialEnabledHome;
        break;

      case InterstitialScreen.other:
        shouldShow = _remoteConfig.interstitialEnabledAllScreens;
        break;
    }

    if (!shouldShow) return;

    if (_interstitialAd != null) {
      _interstitialAd!.show();
    }
  }
}
