import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../ad_constants.dart';
import '../../services/remote_config_service.dart';

enum BannerAdScreen { onboarding, home, other, splash }

class BannerAdWidget extends StatefulWidget {
  final BannerAdScreen screen;

  const BannerAdWidget({super.key, this.screen = BannerAdScreen.other});

  @override
  State<BannerAdWidget> createState() => _BannerAdWidgetState();
}

class _BannerAdWidgetState extends State<BannerAdWidget> {
  BannerAd? _bannerAd;
  bool _isLoaded = false;
  int _retryAttempt = 0;
  static const int _maxRetries = 3;
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      if (_bannerAd == null && !_isLoaded && _shouldShowAd()) {
        _loadAd();
      }
    });
  }

  bool _shouldShowAd() {
    if (!AdConstants.adsEnabled) return false;

    // Remote config service available nahi hai toh default true
    if (!Get.isRegistered<RemoteConfigService>()) return true;

    final rc = Get.find<RemoteConfigService>();

    switch (widget.screen) {
      case BannerAdScreen.onboarding:
        return rc.adsEnabledOnboarding;
      case BannerAdScreen.home:
        return rc.adsEnabledHome;
      case BannerAdScreen.other:
        return rc.adsEnabledAllScreens;
      case BannerAdScreen.splash:
        return rc.adsEnabledSplash;
    }
  }

  Future<void> _loadAd() async {
    final adSize =
        await AdSize.getCurrentOrientationAnchoredAdaptiveBannerAdSize(
          MediaQuery.of(context).size.width.truncate(),
        );

    if (adSize == null || !mounted) return;

    _bannerAd = BannerAd(
      adUnitId: AdConstants.bannerAdUnitId,
      size: adSize,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) {
          _retryAttempt = 0;
          if (mounted) setState(() => _isLoaded = true);
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
          _bannerAd = null;

          //  Retry with delay
          if (_retryAttempt < _maxRetries && mounted) {
            _retryAttempt++;
            final delay = Duration(seconds: _retryAttempt * 2);
            print('Banner retry $_retryAttempt in ${delay.inSeconds}s');
            Future.delayed(delay, () {
              if (mounted) _loadAd();
            });
          }
        },
      ),
    )..load();
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isLoaded || _bannerAd == null) return const SizedBox.shrink();

    return SizedBox(
      width: double.infinity,
      height: _bannerAd!.size.height.toDouble(),
      child: AdWidget(ad: _bannerAd!),
    );
  }
}
