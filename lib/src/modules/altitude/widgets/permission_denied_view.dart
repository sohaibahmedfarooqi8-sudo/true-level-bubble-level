import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/altitude_controller.dart';

class PermissionDeniedView extends StatelessWidget {
  final LocationStatus status;
  final VoidCallback onRetry;
  final VoidCallback onOpenSettings;

  const PermissionDeniedView({
    super.key,
    required this.status,
    required this.onRetry,
    required this.onOpenSettings,
  });

  @override
  Widget build(BuildContext context) {
    final String message = status == LocationStatus.serviceDisabled
        ? 'Location services are turned off on your device.\nPlease enable GPS to measure altitude.'
        : 'Location access is needed to measure your\naltitude. Please allow access in settings.';

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.location_off_outlined,
              size: 64,
              color: AppColors.grey.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: AppColors.grey,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: status == LocationStatus.deniedForever
                    ? onOpenSettings
                    : onRetry,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryBlue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  status == LocationStatus.deniedForever
                      ? 'Open Settings'
                      : 'Allow Location Access',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
