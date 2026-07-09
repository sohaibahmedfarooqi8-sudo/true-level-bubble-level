import 'dart:async';
import 'dart:ui';
import 'package:bubble_level_app/src/core/ads/ad_state.dart';
import 'package:bubble_level_app/src/core/ads/interstitial_ads/interstitial_screen.dart';
import 'package:bubble_level_app/src/core/services/remote_config_service.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../ad_constants.dart';

/// Ad flow:
///
/// Navigation ads (splash / onboarding / home):
///   showNavigationAd(screen) → per-screen Remote Config check → show if loaded
///
/// Feature click flow (controlled by active_interstitial_trigger):
///   onClick mode:
///     1st feature click → show onClick ad → dismiss → start cooldown timer
///     2nd feature click → cooldown running → no ad
///     cooldown complete → timerAdReady = true
///     3rd feature click → show timer ad → dismiss → restart cooldown → repeat
///
///   timerOnly mode:
///     any feature click → start cooldown timer (no immediate ad)
///     cooldown complete → show ad automatically → restart cooldown → repeat
///
///   navigation mode:
///     feature clicks ignored (only splash/onboarding/home show ads)
class InterstitialAdService extends GetxService {
  bool get isAdReady => _interstitialAd != null;
  bool get isShowingAd => _isShowingAd;
  bool _adAttemptInProgress = false;
  InterstitialAd? _interstitialAd;
  bool _isLoading = false;
  bool _isShowingAd = false;
  int _retryAttempt = 0;
  static const int _maxRetries = 3;

  late final RemoteConfigService _remoteConfig;

  // --- onClick + timer flow state ---
  Timer? _cooldownTimer;
  bool _cooldownActive = false;
  bool _timerAdReady = false;
  VoidCallback? _pendingDismissCallback;

  // Whether ads are actually enabled -- read from Remote Config, NOT from
  // the hardcoded AdConstants.adsEnabled constant. This ensures fresh app
  // starts (no IDE) use the same source of truth as debug sessions.
  bool get _adsEnabled => AdConstants.adsEnabled;

  @override
  void onInit() {
    super.onInit();

    print("🔥 InterstitialAdService onInit");

    _remoteConfig = Get.find<RemoteConfigService>();

    if (_adsEnabled) {
      print("🔥 Calling _loadAd()");
      _loadAd();
    }
  }

  // ─────────────────────────────────────────────────────────────────
  // Navigation ads  (splash / onboarding / home)
  // ─────────────────────────────────────────────────────────────────
  void showNavigationAd(InterstitialScreen screen) {
    if (!_adsEnabled) return;
    if (!_isNavigationEnabled(screen)) return;

    // Already showing another ad
    if (_isShowingAd) return;

    // Ad already loaded
    if (_interstitialAd != null) {
      _pendingDismissCallback = null;
      _isShowingAd = true;
      _interstitialAd!.show();
      return;
    }

    // Cold app start
    // Load first then automatically show
    _loadAd();

    Timer.periodic(const Duration(milliseconds: 300), (timer) {
      if (_interstitialAd != null && !_isShowingAd) {
        timer.cancel();

        _pendingDismissCallback = null;
        _isShowingAd = true;
        _interstitialAd!.show();
      }

      // Stop waiting after 3 seconds
      if (timer.tick >= 25) {
        timer.cancel();
      }
    });
  }

  bool _isNavigationEnabled(InterstitialScreen screen) {
    switch (screen) {
      case InterstitialScreen.splash:
        return _remoteConfig.interstitialEnabledSplash;
      case InterstitialScreen.onboarding:
        return _remoteConfig.interstitialEnabledOnboarding;
      case InterstitialScreen.home:
        return _remoteConfig.interstitialEnabledHome;
      case InterstitialScreen.other:
        return _remoteConfig.interstitialEnabledAllScreens;
      default:
        return false;
    }
  }

  /// Called when the user leaves a feature screen via the back button
  /// (not by navigating to another feature). Unlike onFeatureClicked(),
  /// this does NOT trigger a fresh onClick ad -- it only fires if a
  /// timer ad was already waiting because the cooldown finished while
  /// the user was sitting on that screen.
  void onFeatureScreenExit() {
    if (!_adsEnabled) return;
    if (_remoteConfig.activeInterstitialTrigger !=
        ActiveInterstitialTrigger.onClick) {
      return;
    }
    if (!_timerAdReady)
      return; // cooldown never finished while here -- do nothing

    _timerAdReady = false;
    _tryShow(onDismiss: _startCooldown);
  }

  // ─────────────────────────────────────────────────────────────────
  // Feature click entry point
  // Called by AppNavigationAdObserver for every feature screen navigation.
  // ─────────────────────────────────────────────────────────────────

  void onFeatureClicked() {
    if (!_adsEnabled) return;

    switch (_remoteConfig.activeInterstitialTrigger) {
      case ActiveInterstitialTrigger.onClick:
        _handleOnClickTrigger();
        break;
      case ActiveInterstitialTrigger.timerOnly:
        _handleTimerOnlyTrigger();
        break;
      case ActiveInterstitialTrigger.navigation:
      case ActiveInterstitialTrigger.disabled:
        // Feature clicks are ignored in these modes -- navigation ads
        // already handled in showNavigationAd() above.
        break;
    }
  }

  // ─────────────────────────────────────────────────────────────────
  // onClick mode:
  //   Feature click 1 → show ad immediately → dismiss → start cooldown
  //   Feature click 2 → cooldown running → no ad
  //   Cooldown complete → timerAdReady = true
  //   Feature click 3 → show timer ad → dismiss → restart cooldown
  // ─────────────────────────────────────────────────────────────────

  void _handleOnClickTrigger() {
    if (!_remoteConfig.clickInterstitialEnabled) return;
    if (_cooldownActive) return;
    // an attempt is already waiting on ad load

    if (_timerAdReady) {
      _timerAdReady = false;
    }
    _tryShow(onDismiss: _startCooldown);
  }

  // ─────────────────────────────────────────────────────────────────
  // timerOnly mode:
  //   Feature click → start cooldown (no immediate ad)
  //   Cooldown complete → show ad automatically
  //   Repeat forever
  // ─────────────────────────────────────────────────────────────────

  void _handleTimerOnlyTrigger() {
    if (!_remoteConfig.timerInterstitialEnabled) return;

    // Only start a new cooldown if one isn't already running.
    // This means tapping multiple features during a single cooldown
    // period doesn't reset the clock -- the original countdown keeps
    // running until the ad fires, then the next feature click restarts it.
    if (_cooldownActive) return;

    _startCooldown(autoShowOnComplete: true);
  }

  // ─────────────────────────────────────────────────────────────────
  // Shared internals
  // ─────────────────────────────────────────────────────────────────

  /// Starts the cooldown timer.
  /// [autoShowOnComplete] = true means the ad fires automatically when
  /// the timer runs out (timerOnly mode).
  /// [autoShowOnComplete] = false means only _timerAdReady is set,
  /// and the next feature click will actually show the ad (onClick mode).
  void _startCooldown({bool autoShowOnComplete = false}) {
    _cooldownTimer?.cancel();
    _cooldownActive = true;
    _timerAdReady = false;

    _cooldownTimer = Timer(_remoteConfig.timerInterstitialInterval, () {
      _cooldownActive = false;

      if (autoShowOnComplete) {
        // timerOnly mode: fire immediately when cooldown ends
        _tryShow(onDismiss: () => _startCooldown(autoShowOnComplete: true));
      } else {
        // onClick mode: set flag, wait for next feature click
        _timerAdReady = true;
      }
    });
  }

  /// Attempts to show the ad. If no ad is loaded yet, silently pre-loads
  /// one for next time instead of blocking the user.
  /// Attempts to show the ad. If no ad is loaded yet (e.g. right after the
  /// Home navigation ad just consumed the previous instance), briefly waits
  /// for the in-flight reload instead of silently dropping the click.
  void _tryShow({required VoidCallback? onDismiss}) {
    if (_interstitialAd != null && !_isShowingAd) {
      _pendingDismissCallback = onDismiss;
      _isShowingAd = true;
      _adAttemptInProgress = false;
      _interstitialAd!.show();
      return;
    }

    if (_isShowingAd) return;

    _adAttemptInProgress = true;
    _loadAd();

    Timer.periodic(const Duration(milliseconds: 50), (timer) {
      if (_interstitialAd != null && !_isShowingAd) {
        timer.cancel();
        _pendingDismissCallback = onDismiss;
        _isShowingAd = true;
        _adAttemptInProgress = false;
        _interstitialAd!.show();
        return;
      }

      if (timer.tick >= 20) {
        // ~3s cold-start allowance
        timer.cancel();
        _adAttemptInProgress = false;
      }
    });
  }

  void handleFeatureScreenExit(VoidCallback onComplete) {
    if (!_adsEnabled ||
        _remoteConfig.activeInterstitialTrigger !=
            ActiveInterstitialTrigger.onClick ||
        !_timerAdReady) {
      onComplete();
      return;
    }

    _timerAdReady = false;
    _tryShow(
      onDismiss: () {
        _startCooldown();
        onComplete();
      },
    );
  }

  void _loadAd() {
    if (_isLoading) return;

    _isLoading = true;

    InterstitialAd.load(
      adUnitId: AdConstants.interstitialAdUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          print("✅ Interstitial Loaded");

          _interstitialAd = ad;
          _isLoading = false;
          _retryAttempt = 0;

          _attachDismissCallback(ad);
        },
        onAdFailedToLoad: (error) {
          print("❌ Interstitial Failed: $error");

          _interstitialAd = null;
          _isLoading = false;

          if (_retryAttempt < _maxRetries) {
            _retryAttempt++;

            Future.delayed(Duration(seconds: _retryAttempt * 2), _loadAd);
          }
        },
      ),
    );
  }

  void _attachDismissCallback(InterstitialAd ad) {
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (ad) {
        _isShowingAd = true;
        AdState.onInterstitialShowing(); //  add karo
      },
      onAdDismissedFullScreenContent: (ad) {
        _isShowingAd = false;
        AdState.onInterstitialDismissed(); //  add karo
        ad.dispose();
        _interstitialAd = null;
        _isLoading = false;
        _loadAd();
        final cb = _pendingDismissCallback;
        _pendingDismissCallback = null;
        cb?.call();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        _isShowingAd = false;
        AdState.onInterstitialDismissed(); // ✅ add karo
        ad.dispose();
        _interstitialAd = null;
        _isLoading = false;
        _pendingDismissCallback = null;
        _loadAd();
      },
    );
  }

  @override
  void onClose() {
    _cooldownTimer?.cancel();
    super.onClose();
  }

  void checkLaserLevelGate(VoidCallback onProceedToGate) {
    if (!_adsEnabled ||
        _remoteConfig.activeInterstitialTrigger !=
            ActiveInterstitialTrigger.onClick ||
        !_timerAdReady) {
      onProceedToGate();
      return;
    }

    _timerAdReady = false;
    _tryShow(
      onDismiss: () {
        _startCooldown();
        onProceedToGate();
      },
    );
  }
}
