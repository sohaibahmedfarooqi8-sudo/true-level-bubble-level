import 'dart:io';

/// Holds the AdMob ad unit IDs used across the app.
///
/// IMPORTANT: These are Google's official TEST ad unit IDs. They are
/// safe to ship and will always serve test ads, but they will never
/// generate real revenue. Replace [_androidBannerProdId], [_iosBannerProdId],
/// [_androidInterstitialProdId], and [_iosInterstitialProdId] with your
/// real AdMob ad unit IDs once your AdMob account and app are approved.
///
/// Do NOT test with real ad unit IDs on a device that hasn't been
/// registered as a test device -- AdMob can suspend accounts for
/// invalid traffic generated this way.
class AdConstants {
  AdConstants._();

  // ---- MASTER SWITCH ----
  // Set to false while the app is still being built/tested, so no
  // banner or interstitial ever loads or shows anywhere in the app --
  // no need to touch any individual screen. Flip back to true once
  // the app is finished and ready to monetize.
  static const bool adsEnabled = true;

  // ---- Test IDs (Google official, safe for development) ----
  static const String _androidBannerTestId =
      'ca-app-pub-3940256099942544/6300978111';
  static const String _iosBannerTestId =
      'ca-app-pub-3940256099942544/2934735716';

  static const String _androidInterstitialTestId =
      'ca-app-pub-3940256099942544/1033173712';
  static const String _iosInterstitialTestId =
      'ca-app-pub-3940256099942544/4411468910';

  // ---- Production IDs (replace these when AdMob account is ready) ----
  static const String _androidBannerProdId =
      'REPLACE_WITH_REAL_ANDROID_BANNER_ID';
  static const String _iosBannerProdId = 'REPLACE_WITH_REAL_IOS_BANNER_ID';

  static const String _androidInterstitialProdId =
      'REPLACE_WITH_REAL_ANDROID_INTERSTITIAL_ID';
  static const String _iosInterstitialProdId =
      'REPLACE_WITH_REAL_IOS_INTERSTITIAL_ID';

  /// Flip this to false once you have real ad unit IDs in place above.
  static const bool useTestAds = true;

  static String get bannerAdUnitId {
    if (useTestAds) {
      return Platform.isAndroid ? _androidBannerTestId : _iosBannerTestId;
    }
    return Platform.isAndroid ? _androidBannerProdId : _iosBannerProdId;
  }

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
}
