import 'package:bubble_level_app/src/core/ads/ad_constants.dart';
import 'package:bubble_level_app/src/core/ads/ad_state.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../services/remote_config_service.dart';

class AppOpenAdService extends GetxService with WidgetsBindingObserver {
  AppOpenAd? _appOpenAd;
  bool _isLoading = false;
  bool _isShowingAd = false;

  //  Ad ki expiry track karo — App Open ads 4 ghante baad expire ho jaate hain
  // Agar purana loaded ad 4 ghante se zyada purana ho to dobara load karo

  DateTime? _appBackgroundedTime;
  static const Duration _minBackgroundDuration = Duration(seconds: 5);

  DateTime? _adLoadTime;
  static const Duration _adExpiry = Duration(hours: 5);

  @override
  void onInit() {
    super.onInit();
    // Lifecycle observer register karo
    WidgetsBinding.instance.addObserver(this);
    _loadAd();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.inactive) {
      _appBackgroundedTime ??= DateTime.now(); // sirf pehli baar set karo
    }

    if (!AdConstants.adsEnabled) return;
    final rc = Get.find<RemoteConfigService>();
    if (!rc.appOpenAdEnabled) return;

    if (state == AppLifecycleState.paused) {
      _appBackgroundedTime = DateTime.now();
      AdState.onAppPausedDuringInterstitial();
      AdState.onAppTrulyPaused();
    }
    if (state == AppLifecycleState.resumed) {
      AdState.onAppResumed();

      if (_appBackgroundedTime != null) {
        final duration = DateTime.now().difference(_appBackgroundedTime!);
        _appBackgroundedTime = null; // ✅ reset karo
        if (duration < _minBackgroundDuration) {
          print(
            '[AppOpenAd] Skipped — too short (${duration.inMilliseconds}ms)',
          );
          return;
        }
      }

      if (AdState.canShowAppOpenAd) {
        _showAdIfAvailable();
      }
    }
  }

  void _loadAd() {
    if (_isLoading) return;
    if (!AdConstants.adsEnabled) return;

    final rc = Get.find<RemoteConfigService>();
    if (!rc.appOpenAdEnabled) return;

    _isLoading = true;

    AppOpenAd.load(
      adUnitId: AdConstants.appOpenAdUnitId,
      request: const AdRequest(),
      adLoadCallback: AppOpenAdLoadCallback(
        onAdLoaded: (ad) {
          _appOpenAd = ad;
          _adLoadTime = DateTime.now(); //  load time record karo
          _isLoading = false;
          print('[AppOpenAd] Loaded successfully');
        },
        onAdFailedToLoad: (error) {
          _appOpenAd = null;
          _isLoading = false;
          print('[AppOpenAd] Failed to load: ${error.message}');
        },
      ),
    );
  }

  bool _isAdValid() {
    if (_appOpenAd == null) return false;
    if (_adLoadTime == null) return false;

    //  4 ghante se purana ad expire maana jayega
    final age = DateTime.now().difference(_adLoadTime!);
    return age < _adExpiry;
  }

  void _showAdIfAvailable() {
    if (_isShowingAd) return;

    // Double-check here too in case state changed between
    // didChangeAppLifecycleState firing and this method running
    if (!AdState.canShowAppOpenAd) {
      print('[AppOpenAd] Blocked by AdState check');
      return;
    }

    if (!_isAdValid()) {
      print('[AppOpenAd] No valid ad — loading fresh one');
      _loadAd();
      return;
    }

    _appOpenAd!.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (ad) {
        _isShowingAd = true;
        print('[AppOpenAd] Showing');
      },
      onAdDismissedFullScreenContent: (ad) {
        _isShowingAd = false;
        ad.dispose();
        _appOpenAd = null;
        print('[AppOpenAd] Dismissed — loading next');
        _loadAd();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        _isShowingAd = false;
        ad.dispose();
        _appOpenAd = null;
        print('[AppOpenAd] Failed to show: ${error.message}');
        _loadAd();
      },
    );

    _appOpenAd!.show();
  }

  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    _appOpenAd?.dispose();
    super.onClose();
  }
}
