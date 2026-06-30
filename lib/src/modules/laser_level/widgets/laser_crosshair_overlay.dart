import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:bubble_level_app/src/core/constants/app_colors.dart';
import 'level_color.dart';

/// Draws the laser crosshair as a single RIGID "+" shape -- both lines
/// always stay 90 degrees apart and rotate TOGETHER as one unit, driven
/// only by [roll] (left/right tilt), exactly like a real laser-level
/// tool's beam. [pitch] does not rotate the cross; it only drives the
/// ball's position inside the bullseye (handled in BullseyeIndicator)
/// and is shown here purely as a readout number.
///
/// - When [showFixedRuler] is true, a static white tick scale spanning
///   the full screen is drawn -- it never rotates or moves, it's just a
///   fixed reference grid.
///
/// Uses LayoutBuilder for an explicit, stable size every paint -- this
/// keeps everything correct across orientation changes (portrait/
/// landscape), unlike Size.infinite which behaves unpredictably inside
/// a rotated Stack child.
class LaserCrosshairOverlay extends StatelessWidget {
  final double pitch;
  final double roll;
  final bool showFixedRuler;

  const LaserCrosshairOverlay({
    super.key,
    required this.pitch,
    required this.roll,
    this.showFixedRuler = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = LevelColor.forTilt(pitch, roll);

    return LayoutBuilder(
      builder: (context, constraints) {
        final size = Size(constraints.maxWidth, constraints.maxHeight);

        return Stack(
          children: [
            // Fixed white tick scale -- only behind the bullseye area,
            // only in bubble mode. Never rotates, never changes color.
            if (showFixedRuler)
              CustomPaint(size: size, painter: _FixedRulerPainter()),

            // The rigid "+" cross: both lines share the SAME roll angle,
            // so they rotate together as one welded unit, always 90
            // degrees apart -- never two independent clock hands.
            CustomPaint(
              size: size,
              painter: _RigidCrossPainter(angleDegrees: roll, color: color),
            ),

            // Labels stay unrotated and readable, fixed near center.
            // X shows the cross's rotation (roll); Y shows pitch, which
            // drives the ball inside the bullseye rather than the lines.
            Positioned(
              left: 0,
              right: 0,
              top: size.height / 2 - 170,
              child: Center(
                child: _DegreeChip(label: 'X', value: roll, color: color),
              ),
            ),
            Positioned(
              left: size.width / 2 + 100,
              top: size.height / 2 - 12,
              child: _DegreeChip(label: 'Y', value: pitch, color: color),
            ),
          ],
        );
      },
    );
  }
}

/// Paints a static tick scale (horizontal + vertical) that spans the
/// FULL screen in both directions, plus a continuous reference line
/// limited to the bullseye's area -- both fixed, never rotating. The
/// continuous line gives a clear, solid reference for when the rotating
/// laser line should align exactly through the bullseye's center.
class _FixedRulerPainter extends CustomPainter {
  static const double _tickSpacing = 24;
  static const double _tickLength = 8;
  static const double _bullseyeLineRadius =
      110; // matches BullseyeIndicator's outer ring

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final tickPaint = Paint()
      ..color = const Color.fromARGB(255, 102, 101, 101).withValues(alpha: 0.7)
      ..strokeWidth = 1.5;
    final solidLinePaint = Paint()
      ..color = const Color.fromARGB(255, 100, 100, 100)
      ..strokeWidth = 1.5;

    // Vertical scale: ticks from the very top to the very bottom of the
    // screen, evenly spaced, centered on the crosshair's vertical axis.
    for (double y = 0; y <= size.height; y += _tickSpacing) {
      canvas.drawLine(
        Offset(center.dx - _tickLength / 2, y),
        Offset(center.dx + _tickLength / 2, y),
        tickPaint,
      );
    }

    // Horizontal scale: ticks from the very left to the very right of
    // the screen, evenly spaced, centered on the crosshair's horizontal axis.
    for (double x = 0; x <= size.width; x += _tickSpacing) {
      canvas.drawLine(
        Offset(x, center.dy - _tickLength / 2),
        Offset(x, center.dy + _tickLength / 2),
        tickPaint,
      );
    }

    // Continuous fixed reference line through the bullseye, top-to-bottom
    // and left-to-right, capped at the bullseye's own radius -- this is
    // the solid line the rotating laser should align with at 0 degrees.
    canvas.drawLine(
      Offset(center.dx, center.dy - _bullseyeLineRadius),
      Offset(center.dx, center.dy + _bullseyeLineRadius),
      solidLinePaint,
    );
    canvas.drawLine(
      Offset(center.dx - _bullseyeLineRadius, center.dy),
      Offset(center.dx + _bullseyeLineRadius, center.dy),
      solidLinePaint,
    );
  }

  @override
  bool shouldRepaint(covariant _FixedRulerPainter oldDelegate) => false;
}

/// Paints both crosshair lines as ONE rigid unit: always exactly 90
/// degrees apart, rotating together by [angleDegrees]. Each line's
/// length is recalculated every frame so it reaches exactly to the
/// screen's edge at the current angle, like a real laser beam hitting
/// the wall on both sides no matter how the tool is tilted.
class _RigidCrossPainter extends CustomPainter {
  final double angleDegrees;
  final Color color;

  _RigidCrossPainter({required this.angleDegrees, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final angleRad = angleDegrees * (math.pi / 180);
    final halfWidth = size.width / 2;
    final halfHeight = size.height / 2;

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(angleRad);

    final linePaint = Paint()
      ..color = color
      ..strokeWidth = 2;

    // In the rotated local frame, "vertical" always points along local Y
    // and "horizontal" along local X -- but their reach to the actual
    // screen edge depends on the rotation, so we still compute each
    // line's half-length from the true (unrotated) direction it points
    // in screen space.
    final verticalHalfLength = _distanceToRectEdge(
      dirX: math.sin(angleRad),
      dirY: math.cos(angleRad),
      halfWidth: halfWidth,
      halfHeight: halfHeight,
    );
    final horizontalHalfLength = _distanceToRectEdge(
      dirX: math.cos(angleRad),
      dirY: math.sin(angleRad),
      halfWidth: halfWidth,
      halfHeight: halfHeight,
    );

    canvas.drawLine(
      Offset(0, -verticalHalfLength),
      Offset(0, verticalHalfLength),
      linePaint,
    );
    canvas.drawLine(
      Offset(-horizontalHalfLength, 0),
      Offset(horizontalHalfLength, 0),
      linePaint,
    );

    canvas.restore();
  }

  /// Distance from center to the rectangle's edge, travelling in
  /// direction (dirX, dirY) -- whichever wall (vertical or horizontal)
  /// the ray hits first along that direction.
  double _distanceToRectEdge({
    required double dirX,
    required double dirY,
    required double halfWidth,
    required double halfHeight,
  }) {
    const epsilon = 1e-6;
    final tx = dirX.abs() < epsilon ? double.infinity : halfWidth / dirX.abs();
    final ty = dirY.abs() < epsilon ? double.infinity : halfHeight / dirY.abs();
    return math.min(tx, ty);
  }

  @override
  bool shouldRepaint(covariant _RigidCrossPainter oldDelegate) {
    return oldDelegate.angleDegrees != angleDegrees ||
        oldDelegate.color != color;
  }
}

class _DegreeChip extends StatelessWidget {
  final String label;
  final double value;
  final Color color;

  const _DegreeChip({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final sign = value >= 0 ? '+' : '';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.backgroundDark.withValues(alpha: 0.85),
        border: Border(left: BorderSide(color: color, width: 3)),
      ),
      child: Text(
        '$label $sign${value.toStringAsFixed(0)}\u00B0',
        style: const TextStyle(
          color: AppColors.white,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      ),
    );
  }
}
