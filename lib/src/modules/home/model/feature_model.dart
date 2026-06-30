class FeatureModel {
  final String title;
  final String? subtitle;
  final String iconPath;
  final bool isPro;
  final double iconHeight; // 🆕
  final double iconWidth; // 🆕

  FeatureModel({
    required this.title,
    this.subtitle,
    required this.iconPath,
    this.isPro = false,
    this.iconHeight = 80, // default for small cards
    this.iconWidth = 120,
  });
}
