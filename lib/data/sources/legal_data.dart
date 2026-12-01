import 'package:flutter/material.dart';
import '../models/legal_model.dart';

class LegalData {
  static const List<LegalClauseModel> privacyPolicyClauses = [
    LegalClauseModel(
      num: '01',
      title: 'Introduction',
      icon: Icons.info_outline,
      items: [
        'This policy applies to all users of this platform.',
        'We respect your privacy and protect your data.',
        'This policy explains how we collect, use, and protect your information.',
      ],
    ),
    LegalClauseModel(
      num: '02',
      title: 'Data We Collect',
      icon: Icons.folder_open_outlined,
      items: [
        'Name and email address',
        'Phone number (if provided)',
        'Profile picture',
        'Device and usage data',
        'Location (if provided)',
      ],
    ),
    LegalClauseModel(
      num: '03',
      title: 'How We Use Data',
      icon: Icons.settings_suggest_outlined,
      items: [
        'improve platform performance',
        'Personalize user experience',
        'Provide better features',
        'Ensure security and prevent fraud',
      ],
    ),
    LegalClauseModel(
      num: '04',
      title: 'Data Sharing',
      icon: Icons.share_outlined,
      items: [
        'We do not sell your personal data',
        'We use trusted third-party services to operate and improve the platform.',
        'Data is shared only to improve platform functionality',
      ],
    ),
    LegalClauseModel(
      num: '05',
      title: 'Payments',
      icon: Icons.payment_outlined,
      items: [
        'We may use third-party payment services',
        'We do not store your payment details',
        'All payments are securely processed',
      ],
    ),
    LegalClauseModel(
      num: '06',
      title: 'Data Security',
      icon: Icons.security_outlined,
      items: [
        'We use secure methods to protect your data',
        'Your data is protected using standard security practices',
        'We continuously improve our security systems',
      ],
    ),
    LegalClauseModel(
      num: '07',
      title: 'Data Retention',
      icon: Icons.timer_outlined,
      items: [
        'We keep your data only as long as needed',
        'You can request data deletion anytime',
      ],
    ),
    LegalClauseModel(
      num: '08',
      title: 'Cookies & Tracking',
      icon: Icons.cookie_outlined,
      items: [
        'We may use cookies and analytics tools',
        'This helps improve user experience',
      ],
    ),
    LegalClauseModel(
      num: '09',
      title: 'Your Rights',
      icon: Icons.gavel_outlined,
      items: [
        'Access your data',
        'Request correction',
        'Request deletion',
        'Withdraw consent anytime',
      ],
    ),
    LegalClauseModel(
      num: '10',
      title: 'Contact Information',
      icon: Icons.contact_support_outlined,
      items: [
        'Developer: Sagar Borkar',
        'Email: sagarborkar0888@gmail.com',
        'Phone: +91 8788357452',
        'Location: India',
      ],
    ),
  ];

  static const List<LegalClauseModel> termsConditionsClauses = [
    LegalClauseModel(
      num: '01',
      title: 'About',
      icon: Icons.info_outline,
      items: [
        'This platform is owned and operated to provide professional app and website development services.',
        'This platform is created to provide services and solutions.',
        'By using this platform, you agree to follow all rules.',
        'We may update these terms at any time without prior notice.',
      ],
    ),
    LegalClauseModel(
      num: '02',
      title: 'User Responsibilities',
      icon: Icons.verified_user_outlined,
      items: [
        'Do not misuse the app.',
        'Do not try to hack or damage the system.',
        'Respect other users and content.',
      ],
    ),
    LegalClauseModel(
      num: '03',
      title: 'Privacy & Data',
      icon: Icons.lock_outline,
      items: [
        'We may collect basic usage data.',
        'Your data is used to improve the app.',
        'We do not sell your personal data.',
      ],
    ),
    LegalClauseModel(
      num: '04',
      title: 'Services',
      icon: Icons.lightbulb_outline,
      items: [
        'We provide app and website development services.',
        'Some features may require updates.',
        'Services may change or stop anytime.',
      ],
    ),
    LegalClauseModel(
      num: '05',
      title: 'Limitations',
      icon: Icons.warning_amber_outlined,
      items: [
        'We are not responsible for misuse.',
        'We are not liable for indirect damages.',
        'Use this platform at your own risk.',
      ],
    ),
  ];
}
