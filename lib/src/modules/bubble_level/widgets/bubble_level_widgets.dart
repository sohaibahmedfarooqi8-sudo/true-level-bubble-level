import 'dart:math';
import 'package:bubble_level_app/src/core/constants/app_assets.dart';
import 'package:bubble_level_app/src/modules/bubble_level/controllers/bubble_level_controllers.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BubbleLevelWidget extends GetView<BubbleLevelController> {
  const BubbleLevelWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildCircularLevel(),
        const SizedBox(height: 50),
        _buildHorizontalBar(),
      ],
    );
  }

  Widget _buildCircularLevel() {
    return Center(
      child: SizedBox(
        width: 400,
        height: 280,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Background Circle
            Image.asset(AppAssets.levelBackground, width: 280, height: 280),

            // Green "level" glow -- fades in on top of the background the
            // moment the ball is centered, fades back out otherwise.
            // Purely visual: reads controller.isCentered but never
            // touches x/y/movement logic. Placed AFTER the background
            // image (not before) so it actually renders on top of it --
            // an opaque background would otherwise hide it completely.
            Obx(
              () => AnimatedOpacity(
                duration: const Duration(milliseconds: 200),
                opacity: controller.isCentered.value ? 1.0 : 0.0,
                child: Container(
                  width: 280,
                  height: 280,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        Colors.green.withValues(alpha: 0.45),
                        Colors.green.withValues(alpha: 0.0),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // Crosshairs (Vertical Line)
            Container(
              width: 1.5,
              height: 248,
              color: Colors.black.withValues(alpha: 0.3),
            ),

            // Crosshairs (Horizontal Line)
            Container(
              width: 248,
              height: 1.5,
              color: Colors.black.withValues(alpha: 0.3),
            ),

            // Central Target Circle
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.black.withValues(alpha: 0.3),
                  width: 1.5,
                ),
              ),
            ),

            // Moving Bubble with Animation for extra smoothness
            Obx(() {
              // Coordinate mapping:
              // Sensor X moves bubble horizontally (negate for natural feel)
              // Sensor Y moves bubble vertically
              double posX = (-controller.x.value / 9.8) * 110;
              double posY = (controller.y.value / 9.8) * 110;

              // Ensure bubble stays within circular bounds
              double distance = sqrt(posX * posX + posY * posY);
              if (distance > 110) {
                double ratio = 110 / distance;
                posX *= ratio;
                posY *= ratio;
              }

              return AnimatedContainer(
                duration: const Duration(milliseconds: 100),
                curve: Curves.easeOutCubic,
                transform: Matrix4.translationValues(posX, posY, 0),
                child: Image.asset(AppAssets.bubbleIcon, width: 50, height: 50),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildHorizontalBar() {
    return Container(
      width: 300,
      height: 40,
      margin: const EdgeInsets.symmetric(horizontal: 30),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 255, 176, 6).withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color.fromARGB(255, 73, 40, 2).withValues(alpha: 0.5),
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Center Indicator Lines
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 1.5,
                height: 25,
                color: const Color.fromARGB(255, 14, 14, 14),
              ),
              const SizedBox(width: 6),
              Container(
                width: 1.5,
                height: 25,
                color: const Color.fromARGB(255, 31, 30, 30),
              ),
            ],
          ),
          // Moving Bubble in Bar
          Obx(() {
            // Horizontal bar typically tracks Roll (X-axis)
            double posX = (-controller.x.value / 9.8) * 125;
            posX = posX.clamp(-125.0, 125.0);

            return AnimatedContainer(
              duration: const Duration(milliseconds: 100),
              curve: Curves.easeOutCubic,
              transform: Matrix4.translationValues(posX, 0, 0),
              child: Image.asset(AppAssets.bubbleIcon, width: 30, height: 30),
            );
          }),
        ],
      ),
    );
  }
}
