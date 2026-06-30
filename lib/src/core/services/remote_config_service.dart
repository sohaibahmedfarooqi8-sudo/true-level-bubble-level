import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:get/get.dart';

class RemoteConfigService extends GetxService {
  late final FirebaseRemoteConfig _rc;

  Future<RemoteConfigService> init() async {
    _rc = FirebaseRemoteConfig.instance;

    await _rc.setConfigSettings(
      RemoteConfigSettings(
        fetchTimeout: const Duration(seconds: 10),
        minimumFetchInterval: Duration.zero,
      ),
    );

    await _rc.setDefaults({
      // Banner
      'ads_enabled_splash': true,
      'ads_enabled_onboarding': true,
      'ads_enabled_home': true,
      'ads_enabled_all_screens': true,

      // Interstitial
      'interstitial_enabled_splash': true,
      'interstitial_enabled_onboarding': true,
      'interstitial_enabled_home': true,
      'interstitial_enabled_all_screens': true,
    });

    // ✅ bool return check karo
    final updated = await _rc.fetchAndActivate();
    print('RemoteConfig fetched: $updated');
    print('onboarding ad: ${_rc.getBool("ads_enabled_onboarding")}');

    return this;
  }

  bool get adsEnabledSplash => _rc.getBool('ads_enabled_splash');
  bool get adsEnabledOnboarding => _rc.getBool('ads_enabled_onboarding');
  bool get adsEnabledHome => _rc.getBool('ads_enabled_home');
  bool get adsEnabledAllScreens => _rc.getBool('ads_enabled_all_screens');
  bool get interstitialEnabledSplash =>
      _rc.getBool('interstitial_enabled_splash');

  bool get interstitialEnabledOnboarding =>
      _rc.getBool('interstitial_enabled_onboarding');

  bool get interstitialEnabledHome => _rc.getBool('interstitial_enabled_home');

  bool get interstitialEnabledAllScreens =>
      _rc.getBool('interstitial_enabled_all_screens');
}
