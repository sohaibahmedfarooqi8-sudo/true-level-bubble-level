import 'package:bubble_level_app/src/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import '../models/language_model.dart';

class LanguageTile extends StatelessWidget {
  final LanguageModel language;
  final VoidCallback onTap;

  const LanguageTile({super.key, required this.language, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 247, 248, 248),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: language.isSelected
                ? AppColors.primaryBlue
                : Colors.grey.withValues(alpha: 0.20),
            width: language.isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            _buildFlag(),
            const SizedBox(width: 14),
            _buildName(),
            const Spacer(),
            _buildCheckbox(),
          ],
        ),
      ),
    );
  }

  Widget _buildFlag() {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.grey.withValues(alpha: 0.08),
      ),
      child: Center(
        child: Text(language.flage, style: const TextStyle(fontSize: 24)),
      ),
    );
  }

  Widget _buildName() {
    return Text(
      language.name,
      style: TextStyle(
        fontSize: 15,
        fontWeight: language.isSelected ? FontWeight.w600 : FontWeight.w400,
        color: language.isSelected ? AppColors.backgroundDark : AppColors.grey,
      ),
    );
  }

  Widget _buildCheckbox() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        color: language.isSelected ? AppColors.primaryBlue : Colors.transparent,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: language.isSelected
              ? AppColors.primaryBlue
              : Colors.grey.withValues(alpha: 0.40),
          width: 1.5,
        ),
      ),
      child: language.isSelected
          ? const Icon(Icons.check, color: Colors.white, size: 14)
          : null,
    );
  }
}
