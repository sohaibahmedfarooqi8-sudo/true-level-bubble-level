import 'package:flutter/material.dart';
import 'package:bubble_level_app/src/core/constants/app_colors.dart';

/// Shows "Pitch: +43°" and "Roll: -1°" side by side. Only visible in bubble mode.
class PitchRollReadout extends StatelessWidget {
  final double pitch;
  final double roll;

  const PitchRollReadout({super.key, required this.pitch, required this.roll});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [_chip('Pitch', pitch), _chip('Roll', roll)],
    );
  }

  Widget _chip(String label, double value) {
    final sign = value >= 0 ? '+' : '';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      color: AppColors.backgroundDark.withValues(alpha: 0.85),
      child: Text(
        '$label: $sign${value.toStringAsFixed(0)}\u00B0',
        style: const TextStyle(
          color: AppColors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
