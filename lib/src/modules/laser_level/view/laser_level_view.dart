import 'package:bubble_level_app/src/core/ads/banner_ads/banner_ad_widget.dart';
import 'package:bubble_level_app/src/core/ads/feature_back_handler.dart';
import 'package:bubble_level_app/src/modules/bubble_level/controllers/bubble_level_controllers.dart';
import 'package:bubble_level_app/src/modules/laser_level/controllers/laser_level_controllers.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:camera/camera.dart';
import 'package:bubble_level_app/src/core/constants/app_colors.dart';
import '../widgets/laser_crosshair_overlay.dart';
import '../widgets/bullseye_indicator.dart';
import '../widgets/laser_level_buttons.dart';
import '../widgets/pitch_roll_readout.dart';

class LaserLevelView extends GetView<LaserLevelController> {
  const LaserLevelView({super.key});

  // The bullseye ball reuses the standalone Bubble Level feature's own
  // controller -- registered alongside LaserLevelController in
  // LaserLevelBinding -- instead of a second, separate implementation.
  BubbleLevelController get _bubbleController =>
      Get.find<BubbleLevelController>();

  @override
  Widget build(BuildContext context) {
    // NOTE: NativeDeviceOrientationReader was removed from this screen.
    // The app is always portrait-locked (see main.dart), so it never
    // actually rotates -- but that sensor-based reader could still
    // report "landscape" purely from how the phone was physically
    // tilted while held upright (the normal way this feature is used),
    // which kept flipping the controller's axis remap on its own and
    // made the crosshair spin in place even while the phone sat still.
    // Since orientation genuinely never changes here, there's nothing
    // for this screen to track.
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.arrow_back),
        ),
        title: const Text(
          'Laser Level',
          style: TextStyle(color: Colors.black87),
        ),
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: Obx(() {
        return Stack(
          children: [
            _cameraBackground(),

            // Crosshair lines: driven by pitch/roll (atan2-based
            // angles) from LaserLevelController.
            Positioned.fill(
              child: LaserCrosshairOverlay(
                pitch: controller.pitch.value,
                roll: controller.roll.value,
                showFixedRuler: controller.isBubbleMode.value,
              ),
            ),

            // Bullseye ball: driven by BubbleLevelController's own x/y
            // (the standalone Bubble Level feature's proven, already-
            // smooth raw-accelerometer approach) -- not by
            // LaserLevelController at all.
            Center(
              child: BullseyeIndicator(
                ballX: _bubbleController.x.value,
                ballY: _bubbleController.y.value,
                showOuterRings: controller.isBubbleMode.value,
                showBall: controller.isBubbleMode.value,
              ),
            ),

            Positioned(
              left: 16,
              right: 16,
              bottom: 24,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (controller.isBubbleMode.value) ...[
                    PitchRollReadout(
                      pitch: controller.pitch.value,
                      roll: controller.roll.value,
                    ),
                    const SizedBox(height: 16),
                  ],
                  LaserLevelButtons(
                    isBubbleMode: controller.isBubbleMode.value,
                    isFrozen: controller.isFrozen.value,
                    onCalibrate: _handleCalibrate,
                    onFreeze: _handleToggleFreeze,
                    onToggleMode: controller.toggleBubbleMode,
                  ),
                ],
              ),
            ),
          ],
        );
      }),
      bottomNavigationBar: const BannerAdWidget(screen: BannerAdScreen.other),
    );
  }

  // Calibrate always zeroes the lines. It also zeroes the ball, but only
  // while bubble mode is showing it -- no point recalibrating a value
  // the user can't currently see.
  void _handleCalibrate() {
    controller.calibrate();
    if (controller.isBubbleMode.value) {
      _bubbleController.calibrate();
    }
  }

  // Same reasoning as calibrate: freeze the lines always; freeze the
  // ball's own controller too, but only when it's the thing on screen.
  void _handleToggleFreeze() {
    controller.toggleFreeze();
    if (controller.isBubbleMode.value) {
      _bubbleController.toggleFreeze();
    }
  }

  Widget _cameraBackground() {
    if (!controller.isCameraReady.value ||
        controller.cameraController == null) {
      return Container(color: AppColors.backgroundDark);
    }
    return SizedBox.expand(child: CameraPreview(controller.cameraController!));
  }
}
