import 'dart:io';

class AdConstants {
  AdConstants._();

  static const bool adsEnabled = true;
  static const bool useTestAds = true;

  // ── Banner ──
  static const String _androidCollapsibleBannerTestId =
      'ca-app-pub-3940256099942544/2014213617';

  static String get collapsibleBannerTestId => _androidCollapsibleBannerTestId;
  static const String _androidBannerTestId =
      'ca-app-pub-3940256099942544/6300978111';
  static const String _iosBannerTestId =
      'ca-app-pub-3940256099942544/2934735716';
  static const String _androidBannerProdId =
      'REPLACE_WITH_REAL_ANDROID_BANNER_ID';
  static const String _iosBannerProdId = 'REPLACE_WITH_REAL_IOS_BANNER_ID';

  static String get bannerAdUnitId {
    if (useTestAds) {
      return Platform.isAndroid ? _androidBannerTestId : _iosBannerTestId;
    }
    return Platform.isAndroid ? _androidBannerProdId : _iosBannerProdId;
  }

  // ── Interstitial ──
  static const String _androidInterstitialTestId =
      'ca-app-pub-3940256099942544/1033173712';
  static const String _iosInterstitialTestId =
      'ca-app-pub-3940256099942544/4411468910';
  static const String _androidInterstitialProdId =
      'REPLACE_WITH_REAL_ANDROID_INTERSTITIAL_ID';
  static const String _iosInterstitialProdId =
      'REPLACE_WITH_REAL_IOS_INTERSTITIAL_ID';

  static String get interstitialAdUnitId {
    if (useTestAds) {
      return Platform.isAndroid
          ? _androidInterstitialTestId
          : _iosInterstitialTestId;
    }
    return Platform.isAndroid
        ? _androidInterstitialProdId
        : _iosInterstitialProdId;
  }

  // ── Native ──
  static const String _androidNativeTestId =
      'ca-app-pub-3940256099942544/2247696110';
  static const String _iosNativeTestId =
      'ca-app-pub-3940256099942544/3986624511';
  static const String _androidNativeProdId =
      'REPLACE_WITH_REAL_ANDROID_NATIVE_ID';
  static const String _iosNativeProdId = 'REPLACE_WITH_REAL_IOS_NATIVE_ID';

  static String get nativeAdUnitId {
    if (useTestAds) {
      return Platform.isAndroid ? _androidNativeTestId : _iosNativeTestId;
    }
    return Platform.isAndroid ? _androidNativeProdId : _iosNativeProdId;
  }

  // ── Rewarded ──
  static const String _androidRewardedTestId =
      'ca-app-pub-3940256099942544/5224354917';
  static const String _iosRewardedTestId =
      'ca-app-pub-3940256099942544/1712485313';
  static const String _androidRewardedProdId =
      'REPLACE_WITH_REAL_ANDROID_REWARDED_ID';
  static const String _iosRewardedProdId = 'REPLACE_WITH_REAL_IOS_REWARDED_ID';

  static String get rewardedAdUnitId {
    if (useTestAds) {
      return Platform.isAndroid ? _androidRewardedTestId : _iosRewardedTestId;
    }
    return Platform.isAndroid ? _androidRewardedProdId : _iosRewardedProdId;
  }

  // ── App Open ──
  static const String _androidAppOpenTestId =
      'ca-app-pub-3940256099942544/9257395921';
  static const String _iosAppOpenTestId =
      'ca-app-pub-3940256099942544/5575463023';
  static const String _androidAppOpenProdId =
      'REPLACE_WITH_REAL_ANDROID_APP_OPEN_ID';
  static const String _iosAppOpenProdId = 'REPLACE_WITH_REAL_IOS_APP_OPEN_ID';

  static String get appOpenAdUnitId {
    if (useTestAds) {
      return Platform.isAndroid ? _androidAppOpenTestId : _iosAppOpenTestId;
    }
    return Platform.isAndroid ? _androidAppOpenProdId : _iosAppOpenProdId;
  }
}
