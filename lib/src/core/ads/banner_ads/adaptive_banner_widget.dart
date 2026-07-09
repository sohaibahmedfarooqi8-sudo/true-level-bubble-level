import 'package:bubble_level_app/src/core/ads/ad_constants.dart';
import 'package:bubble_level_app/src/core/services/remote_config_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'banner_ad_widget.dart';

class AdaptiveBannerWidget extends StatefulWidget {
  final BannerAdScreen screen;

  const AdaptiveBannerWidget({super.key, this.screen = BannerAdScreen.other});

  @override
  State<AdaptiveBannerWidget> createState() => _AdaptiveBannerWidgetState();
}

class _AdaptiveBannerWidgetState extends State<AdaptiveBannerWidget> {
  BannerAd? _bannerAd;

  bool _loaded = false;

  bool _loading = false;

  int _retry = 0;

  static const int _maxRetry = 3;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _loadBanner();
      }
    });
  }

  bool _shouldShowBanner() {
    if (!AdConstants.adsEnabled) return false;

    if (!Get.isRegistered<RemoteConfigService>()) return true;

    final rc = Get.find<RemoteConfigService>();

    if (!rc.adaptiveBannerEnabled) return false;

    switch (widget.screen) {
      case BannerAdScreen.splash:
        return rc.adsEnabledSplash;

      case BannerAdScreen.onboarding:
        return rc.adsEnabledOnboarding;

      case BannerAdScreen.home:
        return rc.adsEnabledHome;

      case BannerAdScreen.other:
        return rc.adsEnabledAllScreens;
    }
  }

  Future<void> _loadBanner() async {
    if (_loading) return;

    if (!_shouldShowBanner()) return;

    _loading = true;

    final size = await AdSize.getCurrentOrientationAnchoredAdaptiveBannerAdSize(
      MediaQuery.of(context).size.width.truncate(),
    );

    if (size == null) {
      _loading = false;
      return;
    }

    _bannerAd = BannerAd(
      adUnitId: AdConstants.bannerAdUnitId,
      size: size,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) {
          _loading = false;

          _retry = 0;

          if (mounted) {
            setState(() {
              _loaded = true;
            });
          }
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();

          _bannerAd = null;

          _loading = false;

          if (_retry < _maxRetry) {
            _retry++;

            Future.delayed(Duration(seconds: _retry * 2), _loadBanner);
          }
        },
      ),
    );

    _bannerAd!.load();
  }

  @override
  void dispose() {
    _bannerAd?.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_loaded || _bannerAd == null) {
      return const SizedBox.shrink();
    }

    return SizedBox(
      width: _bannerAd!.size.width.toDouble(),
      height: _bannerAd!.size.height.toDouble(),
      child: AdWidget(ad: _bannerAd!),
    );
  }
}
