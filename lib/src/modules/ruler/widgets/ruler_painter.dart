import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class RulerPainter extends CustomPainter {
  final double windowSize;
  final double windowBase; // current window start, e.g. 10, 20, 30...
  final String unit; // 'cm' or 'in', changes tick density

  RulerPainter({
    required this.windowSize,
    required this.windowBase,
    required this.unit,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double stepHeight = size.height / windowSize;
    final Paint tickPaint = Paint()
      ..color = AppColors.grey.withValues(alpha: 0.6)
      ..strokeWidth = 1;

    final textStyle = TextStyle(
      fontSize: 10,
      color: AppColors.grey.withValues(alpha: 0.8),
    );

    final double minorStep = unit == 'in' ? 0.125 : 0.1;
    final double labelStep = 0.5;

    for (double i = 0; i <= windowSize; i += minorStep) {
      final double y = i * stepHeight;

      // Round to avoid floating point drift (e.g. 11.49999 instead of 11.5)
      final double actualValue = windowBase + i;
      final double roundedValue = double.parse(actualValue.toStringAsFixed(3));
      final double remainder = roundedValue % labelStep;
      final bool isMajor = remainder < 0.001 || (labelStep - remainder) < 0.001;

      final double tickLength = isMajor ? 28 : 14;

      canvas.drawLine(
        Offset(0, y),
        Offset(tickLength, y),
        tickPaint..strokeWidth = isMajor ? 1.5 : 1,
      );

      if (isMajor) {
        final String label = roundedValue.toStringAsFixed(2);
        final textPainter = TextPainter(
          text: TextSpan(text: label, style: textStyle),
          textDirection: TextDirection.ltr,
        )..layout();
        textPainter.paint(canvas, Offset(tickLength + 6, y - 6));
      }
    }
  }

  @override
  bool shouldRepaint(covariant RulerPainter oldDelegate) {
    return oldDelegate.windowBase != windowBase || oldDelegate.unit != unit;
  }
}
