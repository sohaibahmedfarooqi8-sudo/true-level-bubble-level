import 'package:bubble_level_app/src/core/ads/banner_ads/banner_ad_widget.dart';
import 'package:bubble_level_app/src/core/ads/feature_back_handler.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../controllers/light_meter_controller.dart';
import '../widgets/light_meter_gauge.dart';
import '../widgets/light_value_card.dart';

class LightMeterView extends GetView<LightMeterController> {
  const LightMeterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        centerTitle: true,
        elevation: 0,
        leading: IconButton(
          onPressed: FeatureBackHandler.goBack,
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Text(
          'Light Meter',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 8),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: AppColors.grey.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                // ✅ now reactive — updates as lux changes
                child: Obx(
                  () => Text(
                    controller.lightLevelHint.value,
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              ),

              const SizedBox(height: 50),
              const LightMeterGauge(),

              const Spacer(),

              Obx(() => LightValueCard(lux: controller.luxValue.value)),

              const SizedBox(height: 135),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const BannerAdWidget(screen: BannerAdScreen.other),
    );
  }
}
