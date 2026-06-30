import 'package:bubble_level_app/src/modules/light_meter/widgets/light_meter_ticks_painter.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../controllers/light_meter_controller.dart';

class LightMeterGauge extends StatelessWidget {
  const LightMeterGauge({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<LightMeterController>();

    return SizedBox(
      width: 320,
      height: 196,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Image.asset(
            width: 300,
            AppAssets.lightMeterBase,
            color: const Color.fromARGB(255, 235, 233, 233),
          ),

          Positioned(
            top: 7,
            child: Image.asset(AppAssets.lightMeterArc, width: 310),
          ),

          Positioned(
            top: 18,
            child: SizedBox(
              width: 280,
              height: 140,
              child: CustomPaint(painter: LightMeterTicksPainter()),
            ),
          ),

          // ✅ ONE single combined image (needle + grey circle + blue dot
          // all baked together). Rotation pivot measured directly from
          // the PNG's actual pixel data: the circle's true center sits
          // at 73.5% across, 71% down within this specific image file
          // — converted to Flutter's Alignment(0.47, 0.42). The ENTIRE
          // image rotates around this one fixed point, like a clock
          // hand, nothing is split apart or separately positioned.
          Positioned(
            bottom: 0,
            left: 78,
            child: Obx(
              () => Transform.rotate(
                angle: controller.needleAngle.value,
                alignment: const Alignment(0.47, 0.42),
                child: Image.asset(AppAssets.lightMeterNeedle, width: 100),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
