import 'package:bubble_level_app/src/core/ads/banner_ads/banner_ad_widget.dart';
import 'package:bubble_level_app/src/core/ads/feature_back_handler.dart';
import 'package:bubble_level_app/src/core/constants/app_colors.dart';
import 'package:bubble_level_app/src/modules/bubble_level/controllers/bubble_level_controllers.dart';
import 'package:bubble_level_app/src/modules/bubble_level/widgets/bubble_level_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BubbleLevelView extends GetView<BubbleLevelController> {
  const BubbleLevelView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 10),
            _buildActionButtons(),
            const SizedBox(height: 20),
            _buildHintText(),
            const SizedBox(height: 25),
            const BubbleLevelWidget(),
            const SizedBox(height: 30),
            _buildSensorValues(),
            const SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: const BannerAdWidget(screen: BannerAdScreen.other),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.black),
        onPressed: FeatureBackHandler.goBack,
      ),
      title: const Text(
        'Bubble Level',
        style: TextStyle(
          fontFamily: 'SF Pro Display',
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
      ),
      centerTitle: true,
    );
  }

  Widget _buildActionButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildButton('Calibrate', controller.calibrate),
        const SizedBox(width: 20),
        Obx(
          () => _buildButton(
            controller.isFrozen.value ? 'Unfreeze' : 'Freeze',
            controller.toggleFreeze,
            isActive: controller.isFrozen.value,
          ),
        ),
      ],
    );
  }

  Widget _buildButton(
    String label,
    VoidCallback onTap, {
    bool isActive = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? AppColors.primaryBlue : Colors.white,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: Colors.grey.withValues(alpha: 0.3)),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: 'SF Pro Display',
            color: isActive ? Colors.white : Colors.black,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildHintText() {
    return Obx(
      () => Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.grey.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          'Bubble Level Hint ${controller.hintText}',
          style: const TextStyle(
            fontFamily: 'SF Pro Display',
            fontSize: 14,
            color: Color.fromARGB(255, 34, 34, 34),
          ),
        ),
      ),
    );
  }

  Widget _buildSensorValues() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildValueBox('Pitch', controller.y),
          _buildValueBox('Roll', controller.x),
        ],
      ),
    );
  }

  Widget _buildValueBox(String label, RxDouble value) {
    return Container(
      width: 120,
      padding: const EdgeInsets.symmetric(
        vertical: 8,
      ), // Reduced vertical padding
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.black.withValues(alpha: 0.1),
          width: 1,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min, // Shrink container to content
        children: [
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'SF Pro Display',
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.backgroundDark,
            ),
          ),
          const SizedBox(height: 2), // Reduced gap
          Obx(
            () => Text(
              '${value.value.toStringAsFixed(1)}°',
              style: const TextStyle(
                fontFamily: 'SF Pro Display',
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
