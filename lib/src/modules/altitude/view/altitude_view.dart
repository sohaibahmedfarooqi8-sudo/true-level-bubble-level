import 'package:bubble_level_app/src/core/ads/banner_ads/banner_ad_widget.dart';
import 'package:bubble_level_app/src/core/ads/feature_back_handler.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../controllers/altitude_controller.dart';
import '../widgets/altitude_gauge.dart';
import '../widgets/permission_denied_view.dart';

class AltitudeView extends GetView<AltitudeController> {
  const AltitudeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: Obx(() {
        switch (controller.status.value) {
          case LocationStatus.loading:
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primaryBlue),
            );

          case LocationStatus.denied:
          case LocationStatus.deniedForever:
          case LocationStatus.serviceDisabled:
            return PermissionDeniedView(
              status: controller.status.value,
              onRetry: controller.retry,
              onOpenSettings: controller.openSettings,
            );

          case LocationStatus.granted:
            return _buildContent();
        }
      }),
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
          onTap: () => FeatureBackHandler.goBack(),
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
        'Altitude',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: AppColors.backgroundDark,
        ),
      ),
      centerTitle: true,
    );
  }

  Widget _buildContent() {
    return Column(
      children: [
        const SizedBox(height: 8),
        _buildHint(),
        const SizedBox(height: 32),
        Obx(
          () => AltitudeGauge(
            altitude: controller.altitude.value,
            accuracy: controller.accuracy.value,
          ),
        ),
        const SizedBox(height: 70),
        _buildCoordinates(),
        const Spacer(),
        const SizedBox(height: 32),
      ],
    );
  }

  Widget _buildHint() {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: AppColors.grey.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          'Measure your current height from sea level.',
          style: TextStyle(
            fontSize: 12,
            color: AppColors.grey.withValues(alpha: 0.8),
          ),
        ),
      ),
    );
  }

  Widget _buildCoordinates() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          Expanded(
            child: _coordinateCard('Latitude:', controller.latitude.value),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _coordinateCard('Longitude:', controller.longitude.value),
          ),
        ],
      ),
    );
  }

  Widget _coordinateCard(String label, double value) {
    // ✅ plain widget now — no Obx here, values are already reactive-read by the caller above
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.grey.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.blue, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(fontSize: 12, color: AppColors.grey)),
          const SizedBox(height: 4),
          Text(
            value.toStringAsFixed(7),
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: AppColors.backgroundDark,
            ),
          ),
        ],
      ),
    );
  }
}
