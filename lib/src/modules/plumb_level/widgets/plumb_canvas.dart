import 'package:flutter/material.dart';
import 'plumb_painter.dart';

class PlumbCanvas extends StatelessWidget {
  final double angleInDegrees;

  const PlumbCanvas({super.key, required this.angleInDegrees});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 320, // fixed drawing area — matches your screenshot's proportions
      child: CustomPaint(painter: PlumbPainter(angleInDegrees: angleInDegrees)),
    );
  }
}
