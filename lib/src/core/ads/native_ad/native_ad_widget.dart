import 'package:bubble_level_app/src/core/ads/ad_constants.dart';
import 'package:bubble_level_app/src/core/services/remote_config_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

enum NativeAdScreen { onboarding, home }

class NativeAdWidget extends StatefulWidget {
  final NativeAdScreen screen;
  const NativeAdWidget({super.key, this.screen = NativeAdScreen.home});

  @override
  State<NativeAdWidget> createState() => _NativeAdWidgetState();
}

class _NativeAdWidgetState extends State<NativeAdWidget> {
  NativeAd? _nativeAd;
  bool _isLoaded = false;

  @override
  void initState() {
    super.initState();
    if (_shouldShowAd()) _loadAd();
  }

  bool _shouldShowAd() {
    if (!AdConstants.adsEnabled) return false;
    if (!Get.isRegistered<RemoteConfigService>()) return true;
    final rc = Get.find<RemoteConfigService>();
    switch (widget.screen) {
      case NativeAdScreen.onboarding:
        return rc.nativeAdEnabledOnboarding;
      case NativeAdScreen.home:
        return rc.adsEnabledHome;
    }
  }

  void _loadAd() {
    _nativeAd = NativeAd(
      adUnitId: AdConstants.nativeAdUnitId,
      //  NativeTemplateStyle — koi Kotlin/XML nahi chahiye
      nativeTemplateStyle: NativeTemplateStyle(
        templateType: TemplateType.small,
        mainBackgroundColor: Colors.white,
        cornerRadius: 12.0,
        callToActionTextStyle: NativeTemplateTextStyle(
          backgroundColor: const Color(0xFF1F83FF),
          style: NativeTemplateFontStyle.bold,
          size: 12.0,
        ),
        primaryTextStyle: NativeTemplateTextStyle(
          textColor: const Color(0xFF323232),
          style: NativeTemplateFontStyle.bold,
          size: 14.0,
        ),
        secondaryTextStyle: NativeTemplateTextStyle(
          textColor: const Color(0xFF484848),
          style: NativeTemplateFontStyle.normal,
          size: 12.0,
        ),
      ),
      listener: NativeAdListener(
        onAdLoaded: (ad) {
          if (mounted) setState(() => _isLoaded = true);
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
          _nativeAd = null;
        },
      ),
      request: const AdRequest(),
    )..load();
  }

  @override
  void dispose() {
    _nativeAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isLoaded || _nativeAd == null) return const SizedBox.shrink();
    return SizedBox(height: 90, child: AdWidget(ad: _nativeAd!));
  }
}
