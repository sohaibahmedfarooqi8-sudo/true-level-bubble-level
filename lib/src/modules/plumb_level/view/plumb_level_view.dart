import 'package:bubble_level_app/src/core/ads/banner_ads/banner_ad_widget.dart';
import 'package:bubble_level_app/src/core/ads/feature_back_handler.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../controllers/plumb_level_controller.dart';
import '../widgets/deviation_card.dart';
import '../widgets/plumb_canvas.dart';

class PlumbLevelView extends GetView<PlumbLevelController> {
  const PlumbLevelView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: Column(
        children: [
          const SizedBox(height: 8),
          _buildHint(),
          const SizedBox(height: 24),

          // ✅ Obx #1 — only rebuilds the pendulum drawing when angle changes
          Obx(
            () => PlumbCanvas(angleInDegrees: controller.deviationAngle.value),
          ),

          const Spacer(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Obx(
              () => DeviationCard(angle: controller.deviationAngle.value),
            ),
          ),

          const SizedBox(height: 95),
        ],
      ),
      bottomNavigationBar: const BannerAdWidget(screen: BannerAdScreen.other),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GestureDetector(
          onTap: FeatureBackHandler.goBack,
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.grey.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.arrow_back,
              color: AppColors.backgroundDark,
              size: 20,
            ),
          ),
        ),
      ),
      title: const Text(
        'Plumb Level',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: AppColors.backgroundDark,
        ),
      ),
      centerTitle: true,
    );
  }

  Widget _buildHint() {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.grey.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          'Hold your phone straight against a vertical surface.',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 12,
            color: AppColors.grey.withValues(alpha: 0.85),
          ),
        ),
      ),
    );
  }
}
