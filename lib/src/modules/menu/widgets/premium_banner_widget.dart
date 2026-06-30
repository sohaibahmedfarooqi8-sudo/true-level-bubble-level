import 'package:flutter/material.dart';

class PremiumBannerWidget extends StatelessWidget {
  final VoidCallback onTap;

  const PremiumBannerWidget({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Image.asset('asset/images/join_premium.png', fit: BoxFit.cover),
      ),
    );
  }
}
