import 'package:flutter/material.dart';
import 'package:bubble_level_app/src/core/constants/app_colors.dart';

/// Bottom button row. In laser mode, only "Bubble Level" is shown.
/// In bubble mode, "Calibrate" and "Freeze" appear alongside it.
class LaserLevelButtons extends StatelessWidget {
  final bool isBubbleMode;
  final bool isFrozen;
  final VoidCallback onCalibrate;
  final VoidCallback onFreeze;
  final VoidCallback onToggleMode;

  const LaserLevelButtons({
    super.key,
    required this.isBubbleMode,
    required this.isFrozen,
    required this.onCalibrate,
    required this.onFreeze,
    required this.onToggleMode,
  });

  @override
  Widget build(BuildContext context) {
    if (!isBubbleMode) {
      return Align(
        alignment: Alignment.bottomRight,
        child: _pillButton('Bubble Level', onToggleMode),
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _pillButton('Calibrate', onCalibrate),
        _pillButton(isFrozen ? 'Unfreeze' : 'Freeze', onFreeze),
        _pillButton('Bubble Level', onToggleMode),
      ],
    );
  }

  Widget _pillButton(String label, VoidCallback onTap) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: AppColors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      ),
      child: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
    );
  }
}
