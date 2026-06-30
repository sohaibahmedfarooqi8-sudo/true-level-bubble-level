class LanguageModel {
  final String flage;
  final String name;
  bool isSelected;
  final String languageCode;
  LanguageModel({
    required this.flage,
    required this.name,
    required this.languageCode,
    this.isSelected = false,
  });
}
