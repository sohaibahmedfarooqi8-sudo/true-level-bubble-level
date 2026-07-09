import 'package:google_mobile_ads/google_mobile_ads.dart';

/// the app's lifecycle (in main(), before runApp), before any banner or
/// interstitial ad is loaded.
class AdInitializer {
  AdInitializer._();

  static Future<void> initialize() async {
    await MobileAds.instance.initialize();
    MobileAds.instance.updateRequestConfiguration(
      RequestConfiguration(testDeviceIds: ['D98C3D12E56E91B04B0E3C3EDD71F5E7']),
    );
  }
}
