import 'package:google_mobile_ads/google_mobile_ads.dart';

/// Initializes the Google Mobile Ads SDK. Must be called once, early in
/// the app's lifecycle (in main(), before runApp), before any banner or
/// interstitial ad is loaded.
class AdInitializer {
  AdInitializer._();

  static Future<void> initialize() async {
    await MobileAds.instance.initialize();
  }
}
