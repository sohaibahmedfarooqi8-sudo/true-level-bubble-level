import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../services/remote_config_service.dart';
import 'banner_ad_widget.dart';
import 'collapsible_banner_widget.dart';

/// A/B banner switcher -- reads the `banner_type` Remote Config
/// experiment value and shows the matching banner widget.
/// Use this anywhere you'd normally place BannerAdWidget directly.
class ABBannerWidget extends StatelessWidget {
  final BannerAdScreen screen;

  const ABBannerWidget({super.key, this.screen = BannerAdScreen.other});

  @override
  Widget build(BuildContext context) {
    final isCollapsible =
        Get.isRegistered<RemoteConfigService>() &&
        Get.find<RemoteConfigService>().bannerType == 'collapsible';

    return isCollapsible
        ? CollapsibleBannerWidget(screen: screen)
        : BannerAdWidget(screen: screen);
  }
}
