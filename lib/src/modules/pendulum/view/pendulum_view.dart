import 'dart:math';
import 'package:bubble_level_app/src/core/ads/banner_ads/banner_ad_widget.dart';
import 'package:bubble_level_app/src/core/ads/feature_back_handler.dart';
import 'package:bubble_level_app/src/core/constants/app_assets.dart';
import 'package:bubble_level_app/src/core/constants/app_colors.dart';
import 'package:bubble_level_app/src/modules/pendulum/controllers/pendulum_controller.dart';
import 'package:bubble_level_app/src/modules/pendulum/widgets/pendulum_painter.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui' as ui;

class PendulumView extends StatefulWidget {
  const PendulumView({super.key});

  @override
  State<PendulumView> createState() => _PendulumViewState();
}

class _PendulumViewState extends State<PendulumView>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  final controller = Get.find<PendulumController>();
  ui.Image? _bobImage;

  @override
  void initState() {
    super.initState();
    // Initial period calculation
    final initialDuration = Duration(
      milliseconds: (controller.period * 1000).toInt(),
    );

    _animationController = AnimationController(
      vsync: this,
      duration: initialDuration,
    )..repeat(); // We use a single linear repeat and handle the sine wave in the builder

    _loadAsset();

    // Listen for length changes to update animation duration smoothly
    ever(controller.length, (double newLength) {
      final newDuration = Duration(
        milliseconds: (controller.period * 1000).toInt(),
      );
      _animationController.duration = newDuration;
      if (!_animationController.isAnimating) {
        _animationController.repeat();
      }
    });
  }

  Future<void> _loadAsset() async {
    final image = await loadUiImage(AppAssets.pendulumBob);
    setState(() {
      _bobImage = image;
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      // SingleChildScrollView instead of a bare Column: when the banner
      // ad takes up space at the bottom, the body has less height to
      // work with. A bare Column with fixed-height children (the 300px
      // pendulum area, etc.) would overflow in that reduced space --
      // wrapping in a scroll view means it simply scrolls a little
      // instead of throwing a RenderFlex overflow error. On screens
      // tall enough to fit everything, this looks identical (no visible
      // scrolling needed).
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 15),
            _buildInfoTag(),
            const SizedBox(height: 15),
            _buildPendulumArea(),
            // Spacer() only works inside a Flex with bounded height: a
            // ScrollView gives its child unbounded height, so Spacer
            // would assert/fail here. A fixed gap replaces it.
            const SizedBox(height: 30),
            _buildLengthControl(),
            const SizedBox(height: 25),
            _buildTimeDisplay(),
            const SizedBox(height: 45),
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
        'Pendulum',
        style: TextStyle(
          fontFamily: 'SF Pro Display',
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
      ),
      centerTitle: true,
    );
  }

  Widget _buildInfoTag() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Text(
        'Checks if a surface is straight or tilted.',
        style: TextStyle(
          fontFamily: 'SF Pro Display',
          fontSize: 12,
          color: Color.fromARGB(255, 26, 25, 25),
        ),
      ),
    );
  }

  Widget _buildPendulumArea() {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        // Natural oscillation: angle = maxAngle * cos(2 * pi * t / T)
        // _animationController.value goes from 0.0 to 1.0 over one full period T
        final double maxAngle = 0.45; // ~25 degrees
        final double angle =
            maxAngle * cos(2 * pi * _animationController.value);

        return Obx(
          () => CustomPaint(
            size: const Size(double.infinity, 300),
            painter: PendulumPainter(
              angle: angle,
              length: controller.length.value,
              image: _bobImage,
            ),
          ),
        );
      },
    );
  }

  Widget _buildLengthControl() {
    return Column(
      children: [
        const Text(
          'Length',
          style: TextStyle(
            fontFamily: 'SF Pro Display',
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Obx(
            () => Column(
              children: [
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    activeTrackColor: AppColors.primaryBlue,
                    inactiveTrackColor: Colors.grey.withValues(alpha: 0.2),
                    thumbColor: AppColors.primaryBlue,
                    trackHeight: 12.0,
                    thumbShape: const RoundSliderThumbShape(
                      enabledThumbRadius: 12.0,
                    ),
                  ),
                  child: Slider(
                    value: controller.length.value,
                    min: 0.1,
                    max: 2.0,
                    onChanged: controller.updateLength,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      '0 m',
                      style: TextStyle(fontSize: 10, color: Colors.grey),
                    ),
                    Text(
                      '2.00 m',
                      style: TextStyle(fontSize: 10, color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTimeDisplay() {
    return Container(
      width: 200,
      height: 84, // was 79 -- too tight by ~1px for the 48px RichText below
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [AppColors.primaryBlue, AppColors.primaryYellow],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Time taken in Full Swing',
            style: TextStyle(
              fontFamily: 'SF Pro Display',
              color: Colors.white,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 4),
          Obx(
            () => RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: controller.period.toStringAsFixed(2),
                    style: const TextStyle(
                      fontFamily: 'SF Pro Display',
                      color: Colors.white,
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const TextSpan(
                    text: ' s',
                    style: TextStyle(
                      fontFamily: 'SF Pro Display',
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
