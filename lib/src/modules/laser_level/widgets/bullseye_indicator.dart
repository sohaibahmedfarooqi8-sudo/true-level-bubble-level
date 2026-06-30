import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'level_color.dart';

/// Innermost ring is always visible. Middle and outer rings only show
/// when [showOuterRings] is true (i.e. after "Bubble Level" is tapped).
/// A glowing ball moves inside based on raw accelerometer [ballX]/[ballY]
/// (NOT angles -- same simple low-pass-filtered values the standalone
/// Bubble Level feature uses), clamped to the outermost ring currently
/// visible. Fades orange -> green near level.
class BullseyeIndicator extends StatelessWidget {
  final double ballX;
  final double ballY;
  final bool showOuterRings;
  final bool showBall;

  static const double _innerRadius = 30; // always visible
  static const double _middleRadius = 70;
  static const double _outerRadius = 110;
  static const double _ballDiameter = 34;

  // ballX/ballY are raw accelerometer units (m/s^2), not degrees -- a
  // resting phone reads up to ~9.8 on a fully tilted axis, but in
  // practice values past about 6-7 already mean "almost on its side",
  // so this is the offset at which the ball should reach the ring edge.
  static const double _maxTiltForFullOffset = 7.0;

  const BullseyeIndicator({
    super.key,
    required this.ballX,
    required this.ballY,
    this.showOuterRings = false,
    this.showBall = false,
  });

  @override
  Widget build(BuildContext context) {
    final boundaryRadius = showOuterRings ? _outerRadius : _innerRadius;
    final maxOffset = boundaryRadius - (_ballDiameter / 2);
    final offset = _clampToCircle(dx: ballX, dy: ballY, maxOffset: maxOffset);
    final color = _ballColor(ballX, ballY);

    return SizedBox(
      width: _outerRadius * 2,
      height: _outerRadius * 2,
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (showOuterRings) _ring(_outerRadius * 2),
          if (showOuterRings) _ring(_middleRadius * 2),
          _ring(_innerRadius * 2), // always visible
          if (showBall)
            Transform.translate(
              offset: offset,
              child: _ball(color),
            ),
        ],
      ),
    );
  }

  /// Converts raw ballX/ballY into a screen offset, scaled so the ball
  /// never escapes the circular boundary -- even when both axes are near
  /// their max at once. Clamping dx/dy independently would let the ball
  /// drift into the corners of a square, past the actual circle edge.
  Offset _clampToCircle({required double dx, required double dy, required double maxOffset}) {
    // Map raw accelerometer units -> pixel offset (uncapped).
    final rawDx = (dx / _maxTiltForFullOffset) * maxOffset;
    final rawDy = (dy / _maxTiltForFullOffset) * maxOffset;

    final distance = math.sqrt(rawDx * rawDx + rawDy * rawDy);
    if (distance <= maxOffset || distance == 0) {
      return Offset(rawDx, rawDy);
    }

    // Scale both axes down together so the point lands exactly on the
    // circle's edge instead of past it.
    final scale = maxOffset / distance;
    return Offset(rawDx * scale, rawDy * scale);
  }

  /// Color blend calibrated for raw accelerometer units (m/s^2), not
  /// degrees -- LevelColor.forTilt() is tuned for the crosshair lines'
  /// angle scale (up to ~20 degrees) and would misbehave if fed these
  /// much-smaller-range raw values directly.
  Color _ballColor(double x, double y) {
    const maxForFullFar = 6.0; // m/s^2 away from 0,0 still fully "far"
    final distance = (x.abs() + y.abs()) / 2;
    final t = (1 - (distance / maxForFullFar)).clamp(0.0, 1.0);
    return Color.lerp(LevelColor.farColor, LevelColor.nearColor, t)!;
  }

  Widget _ring(double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 1.5),
      ),
    );
  }

  Widget _ball(Color color) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      width: _ballDiameter,
      height: _ballDiameter,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        boxShadow: [
          BoxShadow(color: color.withOpacity(0.7), blurRadius: 16, spreadRadius: 2),
        ],
      ),
    );
  }
}