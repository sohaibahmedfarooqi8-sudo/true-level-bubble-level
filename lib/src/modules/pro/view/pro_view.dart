import 'package:bubble_level_app/src/core/ads/banner_ads/banner_ad_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/pro_controller.dart';
import '../widgets/pricing_plan_card.dart';

class ProView extends GetView<ProController> {
  const ProView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildImageWithOverlay(context),
              _buildFeaturesList(),
              const SizedBox(height: 24),
              _buildPricingRow(),
              const SizedBox(height: 24),
              _buildStartButton(),
              const SizedBox(height: 16),
              _buildFooterNote(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const BannerAdWidget(screen: BannerAdScreen.other),
    );
  }

  // ── Image with dark fade at bottom (same technique as splash/onboarding,
  // but fading into dark background instead of white) + close button ──
  Widget _buildImageWithOverlay(BuildContext context) {
    final size = MediaQuery.of(context).size;
    const fadeHeight = 140.0;

    return SizedBox(
      height: size.height * 0.42,
      child: Stack(
        children: [
          // Photo
          Positioned.fill(
            child: Image.asset(
              AppAssets
                  .proBackground, // reuse or swap with your pro image asset
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
              errorBuilder: (_, _, _) => Container(color: AppColors.cardDark),
            ),
          ),

          // Dark gradient fade — blends image bottom into dark bg, no hard cut
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: fadeHeight,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.backgroundDark.withValues(alpha: 0.0),
                    AppColors.backgroundDark.withValues(alpha: 0.55),
                    AppColors.backgroundDark.withValues(alpha: 0.90),
                    AppColors.backgroundDark,
                  ],
                  stops: const [0.0, 0.45, 0.75, 1.0],
                ),
              ),
            ),
          ),

          // Close (X) button
          Positioned(
            top: 8,
            right: 16,
            child: GestureDetector(
              onTap: controller.closeScreen,
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.9),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.close, size: 18, color: Colors.black),
              ),
            ),
          ),

          // "Get Premium" title — sits on top of the fade
          Positioned(left: 0, right: 0, bottom: 16, child: _buildTitle()),
        ],
      ),
    );
  }

  Widget _buildTitle() {
    return Column(
      children: [
        const Text(
          'Get',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            fontStyle: FontStyle.italic,
            color: Colors.white,
          ),
        ),
        Text(
          'Premium',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w800,
            fontStyle: FontStyle.italic,
            color: AppColors.primaryYellow,
          ),
        ),
      ],
    );
  }

  Widget _buildFeaturesList() {
    const features = ['Unlimited Measuring', 'No ADS', 'Unlock Laser Level'];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 8),
      child: Column(
        children: features
            .map(
              (text) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    Container(
                      width: 18,
                      height: 18,
                      decoration: const BoxDecoration(
                        color: AppColors.primaryBlue,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check,
                        size: 12,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      text,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _buildPricingRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Obx(
        () => Row(
          children: List.generate(controller.plans.length, (index) {
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  right: index != controller.plans.length - 1 ? 10 : 0,
                ),
                child: PricingPlanCard(
                  plan: controller.plans[index],
                  onTap: () => controller.selectPlan(index),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget _buildStartButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: SizedBox(
        width: double.infinity,
        height: 56,
        child: ElevatedButton(
          onPressed: controller.startNow,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryYellow,
            foregroundColor: Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(32),
            ),
            elevation: 0,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Text(
                'Start Now',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
              SizedBox(width: 8),
              Icon(Icons.arrow_forward, size: 18),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFooterNote() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          style: TextStyle(
            fontSize: 11,
            color: Colors.white.withValues(alpha: 0.55),
            height: 1.5,
          ),
          children: [
            const TextSpan(text: 'Recurring billing. '),
            TextSpan(
              text: 'Cancel anytime',
              style: TextStyle(
                color: AppColors.primaryYellow,
                fontWeight: FontWeight.w600,
              ),
            ),
            const TextSpan(text: ' on\nGoogle Play Store.'),
          ],
        ),
      ),
    );
  }
}
