import 'dart:math';
import 'package:flutter/material.dart';

class LightMeterTicksPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color.fromARGB(255, 151, 151, 151)
      ..strokeWidth = 1.3
      ..strokeCap = StrokeCap.round;

    final center = Offset(size.width / 2, size.height);

    final outerRadius = size.width / 2 - 8;
    final innerRadius = outerRadius - 10;

    for (int i = 0; i <= 60; i++) {
      final angle = pi + (i * pi / 60);

      final start = Offset(
        center.dx + outerRadius * cos(angle),
        center.dy + outerRadius * sin(angle),
      );

      final end = Offset(
        center.dx + innerRadius * cos(angle),
        center.dy + innerRadius * sin(angle),
      );

      canvas.drawLine(start, end, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
