import 'dart:math';
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class PlumbPainter extends CustomPainter {
  final double angleInDegrees;
  static const double centerTolerance = 2.0; // ✅ matches controller's tolerance

  PlumbPainter({required this.angleInDegrees});

  @override
  void paint(Canvas canvas, Size size) {
    final double pivotX = size.width / 2;
    final double pivotY = 0;
    final double pendulumLength = size.height * 0.85;

    final double angleInRadians = angleInDegrees * (pi / 180);

    final double ballX = pivotX + (pendulumLength * sin(angleInRadians));
    final double ballY = pivotY + (pendulumLength * cos(angleInRadians));

    // ✅ wider zone now — within ±2° counts as "centered enough" for color
    final bool isCentered = angleInDegrees.abs() <= centerTolerance;
    final Color activeColor = isCentered
        ? AppColors.primaryBlue
        : AppColors.primaryYellow;

    // ✅ thicker + darker reference line, easier to see and align against
    final Paint referenceLinePaint = Paint()
      ..color = AppColors.backgroundDark.withValues(alpha: 0.55)
      ..strokeWidth = 2.5;
    _drawDashedLine(
      canvas,
      Offset(pivotX, pivotY),
      Offset(pivotX, pivotY + pendulumLength),
      referenceLinePaint,
    );

    final Paint swingLinePaint = Paint()
      ..color = activeColor
      ..strokeWidth = 2.5;
    canvas.drawLine(
      Offset(pivotX, pivotY),
      Offset(ballX, ballY),
      swingLinePaint,
    );

    final Paint pivotPaint = Paint()..color = AppColors.backgroundDark;
    canvas.drawCircle(Offset(pivotX, pivotY), 6, pivotPaint);

    final Paint ballPaint = Paint()..color = activeColor;
    canvas.drawCircle(Offset(ballX, ballY), 9, ballPaint);
  }

  void _drawDashedLine(Canvas canvas, Offset start, Offset end, Paint paint) {
    const double dashLength = 6;
    const double gapLength = 4;
    final double totalLength = (end - start).distance;
    final Offset direction = (end - start) / totalLength;

    double drawn = 0;
    while (drawn < totalLength) {
      final double segmentEnd = (drawn + dashLength).clamp(0, totalLength);
      canvas.drawLine(
        start + direction * drawn,
        start + direction * segmentEnd,
        paint,
      );
      drawn += dashLength + gapLength;
    }
  }

  @override
  bool shouldRepaint(covariant PlumbPainter oldDelegate) {
    return oldDelegate.angleInDegrees != angleInDegrees;
  }
}
