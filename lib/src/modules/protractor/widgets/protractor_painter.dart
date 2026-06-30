import 'dart:math';
import 'package:bubble_level_app/src/modules/protractor/controllers/protrector_controller.dart';
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class ProtractorPainter extends CustomPainter {
  final double currentAngle;

  ProtractorPainter({required this.currentAngle});

  @override
  void paint(Canvas canvas, Size size) {
    final Offset center = Offset(size.width / 2, size.height / 2);
    final double radius = size.width / 2;
    // for drawing — reverse of the +180 offset applied in the controller.
    final double mathAngle = (currentAngle - 180 + 360) % 360;
    final double handleRad = mathAngle * (pi / 180);

    // ── Blue fill sweep — starts at dial's 90° mark, sweeps to handle ──
    final double mathFillStart =
        (ProtractorController.fillStartAngle - 180 + 360) % 360;
    final double startRad = mathFillStart * (pi / 180);

    double sweepDegrees = currentAngle - ProtractorController.fillStartAngle;
    if (sweepDegrees < 0) sweepDegrees += 360;
    final double sweepRad = sweepDegrees * (pi / 180);

    final Paint fillPaint = Paint()
      ..color = AppColors.primaryBlue.withValues(alpha: 0.35)
      ..style = PaintingStyle.fill;

    final Path fillPath = Path()
      ..moveTo(center.dx, center.dy)
      ..arcTo(
        Rect.fromCircle(center: center, radius: radius * 0.78),
        startRad,
        sweepRad,
        false,
      )
      ..close();
    canvas.drawPath(fillPath, fillPaint);

    // ── Yellow draggable handle dot, positioned using corrected math angle ──
    final double handleRadius = radius * 0.55;
    final Offset handlePos = Offset(
      center.dx + handleRadius * cos(handleRad),
      center.dy + handleRadius * sin(handleRad),
    );

    final Paint linePaint = Paint()
      ..color = AppColors.primaryBlue
      ..strokeWidth = 2.5;
    canvas.drawLine(center, handlePos, linePaint);

    final Paint pivotPaint = Paint()..color = AppColors.primaryYellow;
    canvas.drawCircle(center, 6, pivotPaint);

    final Paint handleOuterPaint = Paint()..color = Colors.white;
    canvas.drawCircle(handlePos, 16, handleOuterPaint);
    final Paint handleInnerPaint = Paint()..color = AppColors.primaryBlue;
    canvas.drawCircle(handlePos, 10, handleInnerPaint);
  }

  @override
  bool shouldRepaint(covariant ProtractorPainter oldDelegate) {
    return oldDelegate.currentAngle != currentAngle;
  }
}
