import 'package:bubble_level_app/src/core/ads/rewarded_ad/rewarded_ad_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../routes/app_routes.dart';

class LaserLevelGateDialog extends StatelessWidget {
  final VoidCallback onAccessGranted;

  const LaserLevelGateDialog({super.key, required this.onAccessGranted});

  @override
  Widget build(BuildContext context) {
    final rewardedService = Get.find<RewardedAdService>();

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      backgroundColor: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Crown icon
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: AppColors.primaryYellow.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.workspace_premium_rounded,
                color: AppColors.primaryYellow,
                size: 36,
              ),
            ),
            const SizedBox(height: 16),

            // Title
            const Text(
              'Premium Feature',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: AppColors.backgroundDark,
              ),
            ),
            const SizedBox(height: 8),

            // Description
            Text(
              'Laser Level is available for Premium users only. '
              'Watch a short ad to use it for free, or upgrade to Premium '
              'for unlimited access.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                height: 1.5,
                color: AppColors.grey,
              ),
            ),
            const SizedBox(height: 24),

            // Watch Ad button — reactive to ad ready state
            Obx(
              () => SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: rewardedService.isAdReady.value
                      ? () {
                          Get.back(); // close dialog first
                          rewardedService.showAd(
                            onRewarded: () {
                              // ✅ Reward earned — navigate to Laser Level
                              onAccessGranted();
                            },
                            onDismissed: () {
                              // User skipped the ad — show a message
                              Get.snackbar(
                                'Access Denied',
                                'Please watch the full ad to access Laser Level.',
                                snackPosition: SnackPosition.BOTTOM,
                                backgroundColor: AppColors.backgroundDark,
                                colorText: Colors.white,
                                duration: const Duration(seconds: 3),
                              );
                            },
                          );
                        }
                      : null, // disabled while ad is loading
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryBlue,
                    disabledBackgroundColor: AppColors.primaryBlue.withOpacity(
                      0.4,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 0,
                  ),
                  icon: rewardedService.isAdReady.value
                      ? const Icon(
                          Icons.play_circle_outline,
                          color: Colors.white,
                        )
                      : const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        ),
                  label: Text(
                    rewardedService.isAdReady.value
                        ? 'Watch Ad (30s) — Use for Free'
                        : 'Loading Ad...',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Go Premium button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.primaryBlue, AppColors.primaryYellow],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: ElevatedButton(
                  onPressed: () {
                    Get.back(); // close dialog
                    Get.toNamed(AppRoutes.pro); // open your existing Pro screen
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(
                        Icons.workspace_premium_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Go Premium',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Cancel
            TextButton(
              onPressed: () => Get.back(),
              child: Text(
                'Maybe Later',
                style: TextStyle(
                  color: AppColors.grey.withOpacity(0.7),
                  fontSize: 13,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
