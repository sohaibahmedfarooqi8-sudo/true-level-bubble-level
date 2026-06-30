class PricingPlanModel {
  final String title;
  final String price;
  bool isSelected;

  PricingPlanModel({
    required this.title,
    required this.price,
    this.isSelected = false,
  });
}
