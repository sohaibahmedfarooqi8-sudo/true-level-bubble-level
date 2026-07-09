import 'package:bubble_level_app/src/core/ads/banner_ads/banner_ad_widget.dart';
import 'package:bubble_level_app/src/core/ads/feature_back_handler.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../controllers/ruler_controller.dart';
import '../widgets/ruler_painter.dart';

class RulerView extends GetView<RulerController> {
  const RulerView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: Column(
        children: [
          const SizedBox(height: 8),
          _buildHint(),
          const SizedBox(height: 16),
          Expanded(child: _buildRulerArea(context)),
          const SizedBox(height: 10),
          _buildValueDisplay(),
          const SizedBox(height: 24),
        ],
      ),
      // splash_view.dart - SIRF TESTING, production se pehle hatana
      bottomNavigationBar: const BannerAdWidget(screen: BannerAdScreen.other),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor:
          Colors.white, // ✅ pure white, not AppColors.white silver tint
      elevation: 0,
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GestureDetector(
          onTap: FeatureBackHandler.goBack,
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.grey.withValues(
                alpha: 0.12,
              ), // ✅ grey circle behind back arrow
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
        'Ruler',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: AppColors.backgroundDark,
        ),
      ),
      centerTitle: true,
      actions: [_buildUnitToggle()],
    );
  }

  Widget _buildUnitToggle() {
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: Obx(
        () => Row(
          children: [
            _unitPill('cm', controller.unit.value == 'cm'),
            const SizedBox(width: 6),
            _unitPill('in', controller.unit.value == 'in'),
          ],
        ),
      ),
    );
  }

  Widget _unitPill(String label, bool selected) {
    return GestureDetector(
      onTap: () => controller.toggleUnit(label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          // ✅ grey when NOT selected, blue when selected (was transparent before)
          color: selected
              ? AppColors.primaryBlue
              : AppColors.grey.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: selected ? Colors.white : AppColors.grey,
          ),
        ),
      ),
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
          'Drag the marker',
          style: TextStyle(
            fontSize: 12,
            color: AppColors.grey.withValues(alpha: 0.8),
          ),
        ),
      ),
    );
  }

  Widget _buildRulerArea(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final double height = constraints.maxHeight;

          return GestureDetector(
            behavior: HitTestBehavior.translucent,
            onVerticalDragUpdate: (details) {
              final double stepHeight = height / RulerController.windowSize;
              final double deltaValue = details.delta.dy / stepHeight;
              controller.updateMarker(
                controller.markerOffset.value + deltaValue,
              );
            },
            child: Stack(
              children: [
                // ✅ Fixed ruler scale — now reactive to windowBase + unit
                Positioned.fill(
                  child: Obx(
                    () => CustomPaint(
                      painter: RulerPainter(
                        windowSize: RulerController.windowSize,
                        windowBase: controller.windowBase.value,
                        unit: controller.unit.value,
                      ),
                    ),
                  ),
                ),
                // Draggable blue marker line
                Obx(() {
                  final double stepHeight = height / RulerController.windowSize;
                  final double markerY =
                      controller.markerOffset.value * stepHeight;

                  return Positioned(
                    top: markerY - 1,
                    left: 0,
                    right: 0,
                    child: _buildMarkerLine(),
                  );
                }),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildMarkerLine() {
    return Row(
      children: [
        Expanded(child: Container(height: 2, color: AppColors.primaryBlue)),
        Container(
          width: 14,
          height: 14,
          decoration: const BoxDecoration(
            color: AppColors.primaryBlue,
            shape: BoxShape.circle,
          ),
        ),
      ],
    );
  }

  Widget _buildValueDisplay() {
    return Center(
      // ✅ centers narrower button instead of stretching full width
      child: Container(
        width: 220, // ✅ reduced from double.infinity
        padding: const EdgeInsets.symmetric(
          vertical: 28,
        ), // ✅ increased height (was 18)
        margin: const EdgeInsets.symmetric(horizontal: 24),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppColors.primaryBlue, AppColors.primaryYellow],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Center(
          child: Obx(
            () => RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: controller.currentValue.toStringAsFixed(2),
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                  TextSpan(
                    text: ' ${controller.unit.value}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
