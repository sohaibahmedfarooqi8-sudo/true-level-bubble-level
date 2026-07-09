import 'package:bubble_level_app/src/core/ads/ad_state.dart';
import 'package:flutter/material.dart';
import '../../../core/ads/native_ad/full_screen_native_ad_widget.dart';
import '../../../core/constants/app_colors.dart';

class OnboardingNativeAdPage extends StatefulWidget {
  final VoidCallback onSkip;
  const OnboardingNativeAdPage({super.key, required this.onSkip});

  @override
  State<OnboardingNativeAdPage> createState() => _OnboardingNativeAdPageState();
}

class _OnboardingNativeAdPageState extends State<OnboardingNativeAdPage> {
  bool _adLoaded = false;
  bool _adFailed = false;
  bool _showCloseButton = false; // 5 second baad show hoga

  @override
  void initState() {
    super.initState();
    AdState.onNativeAdShowing();
    // 5 second baad close button show karo
    Future.delayed(const Duration(seconds: 5), () {
      if (mounted) setState(() => _showCloseButton = true);
    });
  }

  @override
  void dispose() {
    AdState.onNativeAdDismissed(); // page dismiss pe unblock karo
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // ── Full screen native ad ──
          Positioned.fill(
            child: FullScreenNativeAdWidget(
              adUnitId: 'ca-app-pub-3940256099942544/2247696110',
              onAdLoaded: () {
                if (mounted) setState(() => _adLoaded = true);
              },
              onAdFailed: () {
                if (mounted) setState(() => _adFailed = true);
              },
            ),
          ),

          // ── Loading state ──
          if (!_adLoaded && !_adFailed)
            const Center(
              child: CircularProgressIndicator(color: AppColors.primaryBlue),
            ),

          // ── Failed state ──
          if (_adFailed)
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Ad not available',
                    style: TextStyle(color: AppColors.grey),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: widget.onSkip,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryBlue,
                    ),
                    child: const Text(
                      'Continue',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),

          // ── Sponsored badge — top left ──
          Positioned(
            top: 0,
            left: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.55),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.info_outline, size: 11, color: Colors.white),
                      SizedBox(width: 4),
                      Text(
                        'Sponsored',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.2,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // ── Close button — top right, 5 sec baad ──
          if (_showCloseButton)
            Positioned(
              top: 0,
              right: 0,
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: GestureDetector(
                    onTap: widget.onSkip,
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.55),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.close,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
