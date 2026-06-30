import 'package:bubble_level_app/src/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import '../models/onboarding_model.dart';

class OnboardingPageItem extends StatelessWidget {
  final OnboardingModel model;

  const OnboardingPageItem({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    // LayoutBuilder gives the ACTUAL height available to this widget --
    // which already accounts for the AppBar, banner ad, and any other
    // chrome the Scaffold has reserved. MediaQuery.size.height (used
    // previously) is the full device screen height regardless of what
    // else is on screen, so once a banner ad took space at the bottom,
    // the image kept claiming 62% of the FULL screen instead of 62% of
    // what was actually left -- pushing the text below it off-screen.
    return LayoutBuilder(
      builder: (context, constraints) {
        final imageHeight = constraints.maxHeight * 0.80;
        const fadeHeight = 120.0;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildImageWithFade(imageHeight, fadeHeight),
            _buildTextContent(),
          ],
        );
      },
    );
  }

  Widget _buildImageWithFade(double imageHeight, double fadeHeight) {
    return SizedBox(
      height: imageHeight,
      child: Stack(
        children: [
          // ── Full width image, rounded bottom corners only ──
          Positioned.fill(
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
              child: Image.asset(
                model.imagePath,
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
                errorBuilder: (_, _, _) => Container(
                  color: AppColors.cardDark,
                  child: const Center(
                    child: Icon(
                      Icons.image_outlined,
                      color: AppColors.grey,
                      size: 56,
                    ),
                  ),
                ),
              ),
            ),
          ),

          // ── White fade mask at bottom of image ──
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: fadeHeight,
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(32),
                  bottomRight: Radius.circular(32),
                ),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.white.withValues(alpha: 0.0),
                    AppColors.white.withValues(alpha: 0.55),
                    AppColors.white.withValues(alpha: 0.90),
                    AppColors.white,
                  ],
                  stops: const [0.0, 0.45, 0.75, 1.0],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextContent() {
    return Expanded(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(28, 12, 28, 0),
        // If the remaining space is ever still too tight (e.g. a very
        // short device plus a banner ad), this scrolls a few pixels
        // instead of throwing an overflow error -- the same safety net
        // used in pendulum_view.dart.
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _buildTitle(),
            const SizedBox(height: 10),
            _buildDescription(),
          ],
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        children: [
          TextSpan(
            text: model.title,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              fontStyle: FontStyle.italic,
              color: AppColors.backgroundDark, // dark text on white bg
              height: 1.2,
            ),
          ),
          const TextSpan(text: ' '),
          TextSpan(
            text: model.titleAccent,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              fontStyle: FontStyle.italic,
              color: AppColors.primaryYellow,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDescription() {
    return Text(
      model.description,
      textAlign: TextAlign.center,
      style: const TextStyle(
        fontSize: 13,
        height: 1.65,
        color: AppColors.grey,
        fontWeight: FontWeight.w400,
      ),
    );
  }
}
