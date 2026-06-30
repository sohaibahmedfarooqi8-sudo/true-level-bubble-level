import 'dart:async';
import 'dart:math';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class PendulumPainter extends CustomPainter {
  final double angle;
  final double length;
  final ui.Image? image;

  PendulumPainter({required this.angle, required this.length, this.image});

  @override
  void paint(Canvas canvas, Size size) {
    final Paint linePaint = Paint()
      ..color = Colors.black
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    final double centerX = size.width / 2;
    final double topY = 20;

    // Scale length for display (e.g., 1m = 150px)
    final double displayLength = length * 150;

    final double endX = centerX + displayLength * sin(angle);
    final double endY = topY + displayLength * cos(angle);

    // Draw the string
    canvas.drawLine(Offset(centerX, topY), Offset(endX, endY), linePaint);

    // Draw the pendulum weight (bob)
    if (image != null) {
      const double bobSize = 60;
      final Rect destRect = Rect.fromCenter(
        center: Offset(endX, endY),
        width: bobSize,
        height: bobSize,
      );
      canvas.drawImageRect(
        image!,
        Rect.fromLTWH(0, 0, image!.width.toDouble(), image!.height.toDouble()),
        destRect,
        Paint(),
      );
    } else {
      // Fallback if image not loaded
      canvas.drawCircle(Offset(endX, endY), 10, Paint()..color = Colors.amber);
    }
  }

  @override
  bool shouldRepaint(covariant PendulumPainter oldDelegate) {
    return oldDelegate.angle != angle ||
        oldDelegate.length != length ||
        oldDelegate.image != image;
  }
}

/// Helper function to load an asset image into a ui.Image object for Canvas drawing
Future<ui.Image> loadUiImage(String assetPath) async {
  final data = await rootBundle.load(assetPath);
  final list = data.buffer.asUint8List();
  final completer = Completer<ui.Image>();
  ui.decodeImageFromList(list, completer.complete);
  return completer.future;
}
