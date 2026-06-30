import 'package:bubble_level_app/src/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class DotIndicator extends StatelessWidget {
  final int count;
  final int current;

  const DotIndicator({super.key, required this.count, required this.current});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, _buildDot),
    );
  }

  Widget _buildDot(int index) {
    final bool isActive = index == current;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: isActive ? 22 : 8,
      height: 8,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        // ✅ on white bg: active = blue, inactive = light grey
        color: isActive
            ? AppColors.primaryBlue
            : AppColors.grey.withValues(alpha: 0.30),
      ),
    );
  }
}
