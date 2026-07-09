import 'package:bubble_level_app/src/core/ads/banner_ads/ab_banner_widget.dart';
import 'package:bubble_level_app/src/core/ads/banner_ads/banner_ad_widget.dart';
import 'package:bubble_level_app/src/core/ads/banner_ads/collapsible_banner_widget.dart';
import 'package:bubble_level_app/src/core/constants/app_colors.dart';
import 'package:bubble_level_app/src/modules/home/widgets/feature_grid_item.dart';
import 'package:bubble_level_app/src/modules/home/widgets/main_feature_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_assets.dart';
import '../controller/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            _buildMainFeature(),
            const SizedBox(height: 16),
            _buildSecondaryFeatures(),
            const SizedBox(height: 20),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0),
              child: Text(
                'Other Features',
                style: TextStyle(
                  fontFamily: 'SF Pro Display',
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.backgroundDark,
                ),
              ),
            ),
            const SizedBox(height: 16),
            _buildOtherFeaturesGrid(),
            const SizedBox(height: 24),
          ],
        ),
      ),
      bottomNavigationBar: const CollapsibleBannerWidget(
        screen: BannerAdScreen.home,
      ),
      // splash_view.dart - SIRF TESTING, production se pehle hatana
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.menu, color: AppColors.backgroundDark),
        onPressed: controller.openMenu,
      ),
      title: RichText(
        text: const TextSpan(
          style: TextStyle(
            fontFamily: 'SF Pro Display',
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          children: [
            TextSpan(
              text: 'True ',
              style: TextStyle(color: AppColors.backgroundDark),
            ),
            TextSpan(
              text: 'Level',
              style: TextStyle(color: AppColors.primaryBlue),
            ),
          ],
        ),
      ),
      centerTitle: true,
      actions: [_buildProBadge()],
    );
  }

  // ✅ FIXED: solid yellow fill, white text, crown icon from assets
  Widget _buildProBadge() {
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: GestureDetector(
        onTap: controller.openPro,
        child: Container(
          height: 27,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 218, 179, 108),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'PRO',
                style: TextStyle(
                  fontFamily: 'SF Pro Display',
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                  letterSpacing: 0.3,
                ),
              ),
              const SizedBox(width: 5),
              Image.asset(
                AppAssets.crownIcon,
                height: 13,
                width: 13,
                color: Colors.white,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMainFeature() {
    return MainFeatureCard(
      feature: controller.mainFeatures[0],
      onTap: () => controller.navigateToFeature(controller.mainFeatures[0]),
      isLarge: true,
    );
  }

  Widget _buildSecondaryFeatures() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Row(
        children: [
          Expanded(
            child: MainFeatureCard(
              feature: controller.mainFeatures[1],
              onTap: () =>
                  controller.navigateToFeature(controller.mainFeatures[1]),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: MainFeatureCard(
              feature: controller.mainFeatures[2],
              onTap: () =>
                  controller.navigateToFeature(controller.mainFeatures[2]),
            ),
          ),
        ],
      ),
    );
  }

  // ✅ FIXED: mainAxisSpacing reduced 24 → 14 to tighten vertical gap between rows
  Widget _buildOtherFeaturesGrid() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Obx(
        () => GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 0,
            crossAxisSpacing: 8,
            childAspectRatio: 0.85,
          ),
          itemCount: controller.otherFeatures.length,
          itemBuilder: (context, index) {
            return FeatureGridItem(
              feature: controller.otherFeatures[index],
              onTap: () =>
                  controller.navigateToFeature(controller.otherFeatures[index]),
            );
          },
        ),
      ),
    );
  }
}
