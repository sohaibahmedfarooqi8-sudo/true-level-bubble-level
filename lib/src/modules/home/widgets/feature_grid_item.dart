import 'package:bubble_level_app/src/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import '../../../core/constants/app_assets.dart';
import '../model/feature_model.dart';

class FeatureGridItem extends StatelessWidget {
  final FeatureModel feature;
  final VoidCallback onTap;

  const FeatureGridItem({
    super.key,
    required this.feature,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            children: [
              Container(
                height: 70,
                width: 70,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Center(
                  child: Image.asset(feature.iconPath, height: 35, width: 35),
                ),
              ),
              if (feature.isPro)
                Positioned(
                  top: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: AppColors.primaryYellow,
                      shape: BoxShape.circle,
                    ),
                    // ✅ same crown icon as PRO badge, tinted white
                    child: Image.asset(
                      AppAssets.crownIcon,
                      height: 10,
                      width: 10,
                      color: Colors.white,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            feature.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'SF Pro Display',
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: AppColors.backgroundDark,
            ),
          ),
        ],
      ),
    );
  }
}
