import 'package:bubble_level_app/src/core/ads/banner_ads/banner_ad_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/splash_controller.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildImageWithFade(size),
            _buildLogoSection(),
            const SizedBox(height: 16),
            _buildProgressSection(),
            const SizedBox(height: 16),
          ],
        ),
      ),
      // Splash screen - sirf testing ke liye
      bottomNavigationBar: const BannerAdWidget(screen: BannerAdScreen.splash),
    );
  }

  Widget _buildImageWithFade(Size size) {
    const fadeHeight = 120.0;

    return SizedBox(
      height: size.height * 0.55,
      child: Stack(
        children: [
          Positioned.fill(
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
              child: Image.asset(
                AppAssets.splashBackground,
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
                errorBuilder: (_, _, _) => Container(
                  color: AppColors.cardDark,
                  child: const Center(
                    child: Icon(
                      Icons.image_outlined,
                      color: AppColors.grey,
                      size: 56,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: fadeHeight,
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.white.withValues(alpha: 0.0),
                      AppColors.white.withValues(alpha: 0.55),
                      AppColors.white.withValues(alpha: 0.90),
                      AppColors.white,
                    ],
                    stops: const [0.0, 0.45, 0.75, 1.0],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ✅ Icon shrunk to match Figma's smaller size, with the
  // "True Level - Bubble Level" text added as real Flutter Text below it.
  Widget _buildLogoSection() {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Column(
        children: [
          Center(
            child: Image.asset(
              AppAssets.splashLogo,
              width:
                  70, // ✅ reduced from 200 — matches Figma's compact icon size
              fit: BoxFit.contain,
              errorBuilder: (_, _, _) => const SizedBox.shrink(),
            ),
          ),
          const SizedBox(height: 12),
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              children: [
                TextSpan(
                  text: 'True Level - Bubble\n',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w800,
                    fontStyle: FontStyle.italic,
                    color: AppColors.backgroundDark,
                    height: 1.3,
                  ),
                ),
                TextSpan(
                  text: 'Level',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    fontStyle: FontStyle.italic,
                    color: AppColors.primaryBlue,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 48),
      child: Obx(() {
        final double pct = controller.progress.value.clamp(0.0, 1.0);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildPercentLabel(pct),
            const SizedBox(height: 4),
            _buildProgressBar(pct),
          ],
        );
      }),
    );
  }

  Widget _buildPercentLabel(double pct) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double totalWidth = constraints.maxWidth;
        final double filledWidth = totalWidth * pct;
        final double labelWidth = 36.0;
        final double leftOffset = (filledWidth - labelWidth).clamp(
          0.0,
          totalWidth - labelWidth,
        );

        return SizedBox(
          height: 18,
          child: Stack(
            children: [
              AnimatedPositioned(
                duration: const Duration(milliseconds: 30),
                left: leftOffset,
                child: SizedBox(
                  width: labelWidth,
                  child: Text(
                    controller.percentText,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryBlue,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildProgressBar(double pct) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(3),
      child: SizedBox(
        height: 5,
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(3),
                border: Border.all(
                  color: AppColors.grey.withValues(alpha: 0.20),
                  width: 1,
                ),
              ),
            ),
            FractionallySizedBox(
              widthFactor: pct,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.primaryBlue,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
