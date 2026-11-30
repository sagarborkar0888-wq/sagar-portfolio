class PricingPackageModel {
  final String title;
  final String priceInr;
  final String timeline;
  final String targetAudience;
  final List<String> includedFeatures;
  final bool isRecommended;

  const PricingPackageModel({
    required this.title,
    required this.priceInr,
    required this.timeline,
    required this.targetAudience,
    required this.includedFeatures,
    this.isRecommended = false,
  });
}
