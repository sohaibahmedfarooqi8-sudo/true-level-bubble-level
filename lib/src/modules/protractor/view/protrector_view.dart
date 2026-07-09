import 'package:bubble_level_app/src/core/ads/banner_ads/banner_ad_widget.dart';
import 'package:bubble_level_app/src/core/ads/feature_back_handler.dart';
import 'package:bubble_level_app/src/modules/protractor/widgets/protractor_value_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../widgets/protractor_painter.dart';
import 'package:bubble_level_app/src/modules/protractor/controllers/protrector_controller.dart';

class ProtractorView extends GetView<ProtractorController> {
  const ProtractorView({super.key});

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
          _buildDial(context),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Obx(
              () => AngleValueCard(angle: controller.currentAngle.value),
            ),
          ),
          const SizedBox(height: 100),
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
        'Protractor',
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
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: AppColors.grey.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          'Drag to measure',
          style: TextStyle(
            fontSize: 12,
            color: AppColors.grey.withValues(alpha: 0.8),
          ),
        ),
      ),
    );
  }

  Widget _buildDial(BuildContext context) {
    const double dialSize = 320;

    return Center(
      child: SizedBox(
        width: dialSize,
        height: dialSize,
        child: Stack(
          children: [
            // Your yellow ring background image
            Image.asset(
              AppAssets.protractorDial,
              width: dialSize,
              height: dialSize,
              fit: BoxFit.contain,
              errorBuilder: (_, _, _) => Container(
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primaryYellow,
                ),
              ),
            ),
            // Draggable layer on top
            GestureDetector(
              onPanUpdate: (details) =>
                  _handleDrag(details.localPosition, dialSize),
              child: Obx(
                () => CustomPaint(
                  size: Size(dialSize, dialSize),
                  painter: ProtractorPainter(
                    currentAngle: controller.currentAngle.value,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleDrag(Offset localPosition, double dialSize) {
    final Offset center = Offset(dialSize / 2, dialSize / 2);
    final double dx = localPosition.dx - center.dx;
    final double dy = localPosition.dy - center.dy;
    controller.updateAngleFromDrag(dx, dy);
  }
}
