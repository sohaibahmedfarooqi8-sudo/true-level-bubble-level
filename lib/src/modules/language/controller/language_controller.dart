import 'package:bubble_level_app/src/modules/language/models/language_model.dart';
import 'package:bubble_level_app/src/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LanguageController extends GetxController {
  RxList<LanguageModel> languages = <LanguageModel>[
    LanguageModel(
      flage: '🇬🇧',
      name: 'English',
      languageCode: 'en',
      isSelected: true,
    ),
    LanguageModel(flage: '🇵🇰', name: 'Urdu', languageCode: 'ur'),
    LanguageModel(flage: '🇮🇹', name: 'Italian', languageCode: 'it'),
    LanguageModel(flage: '🇩🇪', name: 'German', languageCode: 'de'),
    LanguageModel(flage: '🇰🇷', name: 'Korean', languageCode: 'ko'),
    LanguageModel(flage: '🇦🇪', name: 'Arabic', languageCode: 'ar'),
    LanguageModel(flage: '🇫🇷', name: 'French', languageCode: 'fr'),
    LanguageModel(flage: '🇪🇸', name: 'Spanish', languageCode: 'es'),
  ].obs;

  void selectLanguage(int index) {
    // ✅ Only English is functional for now — any other language shows
    // a "coming soon" dialog instead of actually selecting it.
    if (languages[index].languageCode != 'en') {
      _showComingSoonDialog();
      return;
    }

    for (int i = 0; i < languages.length; i++) {
      languages[i].isSelected = i == index;
    }
    languages.refresh();
  }

  void _showComingSoonDialog() {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Language Not Available',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
        ),
        content: const Text(
          'Sorry, this language isn\'t supported yet. '
          'We\'re working on adding more languages soon — for now, '
          'please continue with English.',
          style: TextStyle(fontSize: 14, height: 1.4),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text(
              'OK',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  void applyLangauge() {
    Get.offAllNamed(AppRoutes.home);
  }
}
