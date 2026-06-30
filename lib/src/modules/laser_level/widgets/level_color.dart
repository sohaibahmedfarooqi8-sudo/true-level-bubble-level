import 'package:flutter/material.dart';

/// Computes the laser-level "how close to level" color: a blend from
/// orange/coral (far from level) to green (perfectly level), shared by
/// the crosshair lines and the bullseye ball so they always agree.
class LevelColor {
  LevelColor._();

  static const Color farColor = Color(0xFFFF5722); // coral/orange
  static const Color nearColor = Color(0xFF00E676); // green

  /// degrees away from 0,0 at which color is still fully "far" (orange).
  static const double _maxDegreesForFullFar = 20;

  /// Returns a color blended between [farColor] and [nearColor] based on
  /// the combined pitch/roll distance from level.
  static Color forTilt(double pitch, double roll) {
    final distance = (pitch.abs() + roll.abs()) / 2;
    final t = (1 - (distance / _maxDegreesForFullFar)).clamp(0.0, 1.0);
    return Color.lerp(farColor, nearColor, t)!;
  }
}
