import 'package:flutter/material.dart';
import '../../../core/constants/app_assets.dart';

class AltitudeGauge extends StatelessWidget {
  final double altitude;
  final double accuracy;

  const AltitudeGauge({
    super.key,
    required this.altitude,
    required this.accuracy,
  });

  @override
  Widget build(BuildContext context) {
    final int wholePart = altitude.truncate();
    final String decimalPart = (altitude - wholePart)
        .abs()
        .toStringAsFixed(2)
        .substring(1);

    return Container(
      width: 260,
      height: 260,
      decoration: const BoxDecoration(shape: BoxShape.circle),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // ✅ Your uploaded image used directly — already has the gradient ring + photo baked in
          Image.asset(
            AppAssets.altitudeBackground,
            width: 260,
            height: 260,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => Container(
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF2A2A2A),
              ),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: '$wholePart',
                      style: const TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                    TextSpan(
                      text: decimalPart,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white.withValues(alpha: 0.8),
                      ),
                    ),
                    const TextSpan(
                      text: ' m',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '± ${accuracy.toStringAsFixed(0)}',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.white.withValues(alpha: 0.7),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
