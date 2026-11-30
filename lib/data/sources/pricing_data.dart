import '../models/pricing_model.dart';

class PricingData {
  static const List<PricingPackageModel> packages = [
    PricingPackageModel(
      title: 'Starter Package',
      priceInr: '₹12,000 – ₹25,000',
      timeline: '1–2 Weeks',
      targetAudience: 'MVPs, Prototypes & Portfolio Apps',
      includedFeatures: [
        'Up to 3–5 Core App Screens',
        'Responsive Material 3 UI / UX',
        'Clean Modular Code Architecture',
        'Basic State Management (Riverpod)',
        'Fast Cross-Platform Deployment',
      ],
      isRecommended: false,
    ),
    PricingPackageModel(
      title: 'Standard App Package',
      priceInr: '₹25,000 – ₹60,000',
      timeline: '2–4 Weeks',
      targetAudience: 'Small Businesses & Startups',
      includedFeatures: [
        'Up to 6–12 Custom App Screens',
        'Backend Integration (Supabase / Firebase)',
        'User Authentication & Secure Database',
        'REST API & Cloudinary Media Uploads',
        'Google Play Store Setup & Deployment',
      ],
      isRecommended: true,
    ),
    PricingPackageModel(
      title: 'Advanced / Enterprise Package',
      priceInr: '₹60,000 – ₹1,20,000+',
      timeline: '4–8 Weeks',
      targetAudience: 'High-Scale Real-Time Applications',
      includedFeatures: [
        '12–25+ Complex Production Screens',
        'Real-time Chat, Feeds & Media Streaming',
        'Advanced State Management & Architecture',
        'Performance Optimization (60 FPS)',
        'Full Deployment & Post-Launch Support',
      ],
      isRecommended: false,
    ),
  ];
}
