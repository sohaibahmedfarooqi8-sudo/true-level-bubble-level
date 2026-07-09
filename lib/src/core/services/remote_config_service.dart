import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:get/get.dart';

enum ActiveInterstitialTrigger { navigation, onClick, timerOnly, disabled }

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
      // Banner Type
      'banner_type': 'normal',

      // Adaptive Banner
      'adaptive_banner_enabled': true,

      // Collapsible Banner
      'collapsible_banner_enabled': true,
      // Banner
      'banner_enabled_splash': true,
      'banner_enabled_onboarding': true,
      'banner_enabled_home': true,
      'banner_enabled_all_screens': true,

      // Interstitial — navigation
      'interstitial_enabled_splash': false,
      'interstitial_enabled_onboarding': false,
      'interstitial_enabled_home': true,
      'interstitial_enabled_all_screens': true,

      // Interstitial — onClick + timer
      'click_interstitial_enabled': true,
      'timer_interstitial_enabled': true,
      'timer_interstitial_seconds': 60,
      // native add
      'native_ad_enabled_onboarding': true,
      // rewarded
      'rewarded_ad_enabled': true,
      'rewarded_ad_unit_id':
          'ca-app-pub-3940256099942544/5224354917', // test ID
      //app open
      'app_open_ad_enabled': true,
      'app_open_ad_unit_id': 'ca-app-pub-3940256099942544/9257395921',
    });

    try {
      final updated = await _rc.fetchAndActivate();
      print('RemoteConfig fetched: $updated');
      print(
        '🧪 A/B banner_type = ${_rc.getString('banner_type')}',
      ); // ← add this
    } catch (e) {
      print('RemoteConfig fetch failed, using defaults: $e');
    }

    return this;
  }

  // ── Banner ──
  bool get adsEnabledSplash => _rc.getBool('banner_enabled_splash');
  bool get adsEnabledOnboarding => _rc.getBool('banner_enabled_onboarding');
  bool get adsEnabledHome => _rc.getBool('banner_enabled_home');
  bool get adsEnabledAllScreens => _rc.getBool('banner_enabled_all_screens');
  String get bannerType => _rc.getString('banner_type');

  bool get adaptiveBannerEnabled => _rc.getBool('adaptive_banner_enabled');

  bool get collapsibleBannerEnabled =>
      _rc.getBool('collapsible_banner_enabled');

  // ── Interstitial navigation ──
  bool get interstitialEnabledSplash =>
      _rc.getBool('interstitial_enabled_splash');
  bool get interstitialEnabledOnboarding =>
      _rc.getBool('interstitial_enabled_onboarding');
  bool get interstitialEnabledHome => _rc.getBool('interstitial_enabled_home');
  bool get interstitialEnabledAllScreens =>
      _rc.getBool('interstitial_enabled_all_screens');
  // naive
  bool get nativeAdEnabledOnboarding =>
      _rc.getBool('native_ad_enabled_onboarding');

  // ── onClick + timer ──
  bool get clickInterstitialEnabled =>
      _rc.getBool('click_interstitial_enabled');
  bool get timerInterstitialEnabled =>
      _rc.getBool('timer_interstitial_enabled');
  Duration get timerInterstitialInterval =>
      Duration(seconds: _rc.getInt('timer_interstitial_seconds'));

  //

  // rewarded
  bool get rewardedAdEnabled => _rc.getBool('rewarded_ad_enabled');

  //apopen

  bool get appOpenAdEnabled => _rc.getBool('app_open_ad_enabled');

  // ── Master trigger ──
  ActiveInterstitialTrigger get activeInterstitialTrigger {
    switch (_rc.getString('active_interstitial_trigger')) {
      case 'onClick':
        return ActiveInterstitialTrigger.onClick;
      case 'timer':
        return ActiveInterstitialTrigger.timerOnly;
      case 'disabled':
        return ActiveInterstitialTrigger.disabled;
      default:
        return ActiveInterstitialTrigger.navigation;
    }
  }
}
