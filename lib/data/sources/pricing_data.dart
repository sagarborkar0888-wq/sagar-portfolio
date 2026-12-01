import '../models/pricing_model.dart';

class PricingData {
  static const List<PricingPackageModel> packages = [
    PricingPackageModel(
      title: 'Basic App',
      priceInr: '₹15,000 – ₹25,000',
      timeline: '5–10 Days',
      targetAudience: 'Simple MVPs, Prototypes & Static Apps',
      includedFeatures: [
        '3–4 Core App Screens (No Backend/Login)',
        'Responsive Material 3 UI / UX',
        'Clean Modular Code Architecture',
        'Signed APK / AAB Build',
        '1 Revision & 7 Days Bug-Fix Support',
      ],
      isRecommended: false,
    ),
    PricingPackageModel(
      title: 'Standard App',
      priceInr: '₹35,000 – ₹60,000',
      timeline: '2–3 Weeks',
      targetAudience: 'Small Businesses & Startups',
      includedFeatures: [
        '5–7 Screens (Auth + 3–4 Core Screens)',
        'Backend Integration (Supabase / Firebase)',
        'User Authentication & Secure Database',
        'REST API Integration & Store Prep',
        '2 Revisions & 14 Days Bug-Fix Support',
      ],
      isRecommended: true,
    ),
    PricingPackageModel(
      title: 'Advanced App',
      priceInr: '₹70,000 – ₹1,25,000+',
      timeline: '3–6 Weeks',
      targetAudience: 'High-Scale Production Applications',
      includedFeatures: [
        '8–12 Custom Production Screens',
        'Scalable Architecture & Custom Animations',
        'Advanced Auth, APIs & Database Setup',
        'Performance Optimization (60 FPS)',
        '2–3 Revisions & 30 Days Priority Support',
      ],
      isRecommended: false,
    ),
  ];
}
