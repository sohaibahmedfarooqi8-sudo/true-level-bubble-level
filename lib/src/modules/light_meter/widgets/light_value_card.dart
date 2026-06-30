import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

class LightValueCard extends StatelessWidget {
  final double lux;

  const LightValueCard({super.key, required this.lux});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      height: 110,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [AppColors.primaryBlue, AppColors.primaryYellow],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Ambient Light',
            style: TextStyle(color: Colors.white, fontSize: 14),
          ),

          const SizedBox(height: 8),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                lux.toInt().toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(width: 6),

              const Padding(
                padding: EdgeInsets.only(bottom: 10),
                child: Text(
                  'lux',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
