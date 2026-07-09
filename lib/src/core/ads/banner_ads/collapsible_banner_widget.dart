import 'package:bubble_level_app/src/core/ads/ad_constants.dart';
import 'package:bubble_level_app/src/core/services/remote_config_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'banner_ad_widget.dart';

class CollapsibleBannerWidget extends StatefulWidget {
  final BannerAdScreen screen;

  const CollapsibleBannerWidget({
    super.key,
    this.screen = BannerAdScreen.other,
  });

  @override
  State<CollapsibleBannerWidget> createState() =>
      _CollapsibleBannerWidgetState();
}

class _CollapsibleBannerWidgetState extends State<CollapsibleBannerWidget> {
  BannerAd? _bannerAd;

  bool _loaded = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadBanner();
    });
  }

  bool _shouldShowBanner() {
    if (!AdConstants.adsEnabled) return false;

    if (!Get.isRegistered<RemoteConfigService>()) {
      return true;
    }

    final rc = Get.find<RemoteConfigService>();

    if (!rc.collapsibleBannerEnabled) {
      return false;
    }

    switch (widget.screen) {
      case BannerAdScreen.home:
        return rc.adsEnabledHome;

      case BannerAdScreen.onboarding:
        return rc.adsEnabledOnboarding;

      case BannerAdScreen.other:
        return rc.adsEnabledAllScreens;

      case BannerAdScreen.splash:
        return rc.adsEnabledSplash;
    }
  }

  Future<void> _loadBanner() async {
    if (!_shouldShowBanner()) return;

    final size = await AdSize.getCurrentOrientationAnchoredAdaptiveBannerAdSize(
      MediaQuery.of(context).size.width.toInt(),
    );

    if (size == null) return;

    _bannerAd = BannerAd(
      adUnitId: AdConstants.collapsibleBannerTestId,

      size: size,

      request: AdRequest(
        extras: const <String, String>{'collapsible': 'bottom'},
      ),

      listener: BannerAdListener(
        onAdLoaded: (_) {
          if (!mounted) return;

          setState(() {
            _loaded = true;
          });
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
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
      height: _bannerAd!.size.height.toDouble(),
      width: _bannerAd!.size.width.toDouble(),
      child: AdWidget(ad: _bannerAd!),
    );
  }
}
