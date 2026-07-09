import 'dart:ui';
import 'package:bubble_level_app/src/core/ads/ad_state.dart';
import 'package:bubble_level_app/src/core/ads/ad_constants.dart';
import 'package:bubble_level_app/src/core/services/remote_config_service.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class RewardedAdService extends GetxService {
  RewardedAd? _rewardedAd;
  bool _isLoading = false;
  int _retryAttempt = 0;
  static const int _maxRetries = 3;

  final RxBool isAdReady = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadAd();
  }

  void _loadAd() {
    if (_isLoading) return;
    if (!AdConstants.adsEnabled) return;

    final rc = Get.find<RemoteConfigService>();
    if (!rc.rewardedAdEnabled) return; // ✅ remote config check

    _isLoading = true;
    isAdReady.value = false;

    RewardedAd.load(
      adUnitId: AdConstants.rewardedAdUnitId, // ✅ from Firebase, not hardcoded
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _rewardedAd = ad;
          _isLoading = false;
          _retryAttempt = 0;
          isAdReady.value = true;
          print('[RewardedAd] Loaded successfully');
        },
        onAdFailedToLoad: (error) {
          _rewardedAd = null;
          _isLoading = false;
          isAdReady.value = false;
          print('[RewardedAd] Failed to load: ${error.message}');

          if (_retryAttempt < _maxRetries) {
            _retryAttempt++;
            final delay = Duration(seconds: _retryAttempt * 2);
            Future.delayed(delay, _loadAd);
          }
        },
      ),
    );
  }

  void showAd({
    required VoidCallback onRewarded,
    required VoidCallback onDismissed,
  }) {
    if (!AdConstants.adsEnabled) {
      onDismissed();
      return;
    }

    final rc = Get.find<RemoteConfigService>();
    if (!rc.rewardedAdEnabled) {
      onDismissed();
      return;
    }

    if (_rewardedAd == null) {
      _loadAd();
      Get.snackbar(
        'Ad Loading',
        'Please wait a moment and try again.',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );
      return;
    }

    bool rewardEarned = false;
    AdState.onInterstitialShowing(); // ✅ blocks App Open while rewarded shows

    _rewardedAd!.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _rewardedAd = null;
        isAdReady.value = false;
        AdState.onInterstitialDismissed(); // ✅ 2s cooldown before App Open

        if (rewardEarned) {
          onRewarded();
        } else {
          onDismissed();
        }
        _loadAd();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        _rewardedAd = null;
        isAdReady.value = false;
        AdState.onInterstitialDismissed();
        print('[RewardedAd] Failed to show: ${error.message}');
        _loadAd();
        onDismissed();
      },
    );

    _rewardedAd!.show(
      onUserEarnedReward: (_, reward) {
        rewardEarned = true;
        print('[RewardedAd] Reward earned: ${reward.amount} ${reward.type}');
      },
    );
  }

  @override
  void onClose() {
    _rewardedAd?.dispose();
    super.onClose();
  }
}
