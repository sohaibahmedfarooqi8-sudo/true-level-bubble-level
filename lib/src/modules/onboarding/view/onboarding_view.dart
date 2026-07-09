import 'package:bubble_level_app/src/core/ads/banner_ads/banner_ad_widget.dart';
import 'package:bubble_level_app/src/core/ads/native_ad/native_ad_widget.dart';
import 'package:bubble_level_app/src/modules/onboarding/widgets/onboarding_native_ad_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../controllers/onboarding_controller.dart';
import '../widgets/dot_indicator.dart';
import '../widgets/onboarding_page_item.dart';

class OnboardingView extends GetView<OnboardingController> {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white, // ✅ white background
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: controller.pageController,
                onPageChanged: controller.onPageChanged,
                itemCount: controller.totalItems,
                itemBuilder: (context, index) {
                  if (index == OnboardingController.adPageIndex) {
                    return OnboardingNativeAdPage(onSkip: controller.nextPage);
                  }
                  final pageIndex = controller.pageIndexFromItem(index);
                  return OnboardingPageItem(model: controller.pages[pageIndex]);
                },
              ),
            ),
            // ✅ Ad page pe dots aur button mat dikhao
            Obx(() {
              if (controller.currentPage.value ==
                  OnboardingController.adPageIndex) {
                return const SizedBox.shrink();
              }
              return _buildBottomSection();
            }),
          ],
        ),
      ),
      bottomNavigationBar: Obx(
        () => controller.currentPage.value == OnboardingController.adPageIndex
            ? const SizedBox.shrink()
            : const NativeAdWidget(),
      ),
    );
  }

  Widget _buildBottomSection() {
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.fromLTRB(24, 4, 24, 36),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Obx(
            () => DotIndicator(
              count: controller.totalItems,
              current: controller.currentPage.value,
            ),
          ),
          Obx(() {
            final isAdPage =
                controller.currentPage.value ==
                OnboardingController.adPageIndex;
            if (isAdPage) return const SizedBox(height: 4);
            return Column(
              children: [const SizedBox(height: 20), _buildContinueButton()],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildContinueButton() {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppColors.primaryBlue, AppColors.primaryYellow],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(32),
          boxShadow: [
            BoxShadow(
              color: AppColors.primaryBlue.withValues(alpha: 0.25),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: ElevatedButton(
          onPressed: controller.nextPage,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(32),
            ),
            elevation: 0,
          ),
          child: Obx(
            () => Text(
              controller.isLastPage ? 'Get Started' : 'Continue',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.2,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
