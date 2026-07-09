import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../routes/app_routes.dart';
import '../models/onboarding_model.dart';

class OnboardingController extends GetxController {
  late final PageController pageController;

  static const int adPageIndex = 2;

  final RxInt currentPage = 0.obs;

  final List<OnboardingModel> pages = const [
    OnboardingModel(
      imagePath: AppAssets.onboarding1,
      title: 'Bubble',
      titleAccent: 'Level',
      description:
          'Measure and align surfaces accurately\nusing the smart Bubble Level tool.',
    ),
    OnboardingModel(
      imagePath: AppAssets.onboarding2,
      title: 'Protra',
      titleAccent: 'ctor',
      description:
          'Measure angles quickly and accurately\nwith the easy-to-use Protractor tool.',
    ),
    OnboardingModel(
      imagePath: AppAssets.onboarding3,
      title: 'Smart',
      titleAccent: 'Ruler',
      description:
          'Get precise measurements instantly\nwith the built-in Smart Ruler feature.',
    ),
    OnboardingModel(
      imagePath: AppAssets.onboarding4,
      title: 'AR',
      titleAccent: 'Measure',
      description:
          'Use augmented reality to measure\nreal-world objects with ease.',
    ),
  ];

  int get totalItems => pages.length + 1;

  int pageIndexFromItem(int itemIndex) {
    if (itemIndex < adPageIndex) return itemIndex;
    return itemIndex - 1;
  }

  @override
  void onInit() {
    super.onInit();
    pageController = PageController();
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  void onPageChanged(int index) => currentPage.value = index;

  bool get isLastPage => currentPage.value == totalItems - 1;

  void nextPage() {
    if (isLastPage) {
      _goToHome();
    } else {
      pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void _goToHome() => Get.offAllNamed(AppRoutes.language);
}
