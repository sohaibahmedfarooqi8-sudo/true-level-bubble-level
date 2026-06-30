import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/pricing_plan_model.dart';

class ProController extends GetxController {
  final RxList<PricingPlanModel> plans = <PricingPlanModel>[
    PricingPlanModel(title: 'Weekly', price: '550 pkr'),
    PricingPlanModel(title: 'Yearly', price: '599 pkr', isSelected: true),
    PricingPlanModel(title: 'One Time Buy', price: '5000 pkr'),
  ].obs;

  void selectPlan(int index) {
    for (int i = 0; i < plans.length; i++) {
      plans[i].isSelected = i == index;
    }
    plans.refresh();
  }

  void startNow() {
    final selected = plans.firstWhere((p) => p.isSelected);

    Get.snackbar(
      'Subscribed!',
      'You selected ${selected.title} plan (${selected.price})',
      backgroundColor: const Color(0xFFFECD3F),
      colorText: Colors.black,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      duration: const Duration(seconds: 2),
    );
  }

  void closeScreen() {
    Get.back();
  }
}
