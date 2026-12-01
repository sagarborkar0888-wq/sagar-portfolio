import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class ContactFaqList extends StatelessWidget {
  final bool isDark;

  const ContactFaqList({super.key, required this.isDark});

  static const List<({String q, String a})> _faqs = [
    (
      q: 'How long does an app take?',
      a: 'Basic takes 5–10 days, Standard takes 2–3 weeks, and Advanced takes 3–6 weeks, depending on project scope and feedback.',
    ),
    (
      q: 'Do you publish to the Play Store?',
      a: 'Yes, I provide signed APK/AAB builds and deployment help. The client provides their own Google Play Store developer account.',
    ),
    (
      q: 'What do you need from me?',
      a: 'Your idea, the list of screens, your logo, and your content. The UI is approved before coding starts.',
    ),
    (
      q: 'Can I make changes later?',
      a: 'Reasonable revisions are included in each package. New features or extra screens are quoted separately.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final textColor = isDark ? Colors.white : AppTheme.lightTextPrimary;
    final subTextColor = isDark
        ? Colors.white70
        : AppTheme.lightTextPrimary.withValues(alpha: 0.72);
    final dividerColor = isDark
        ? Colors.white.withValues(alpha: 0.1)
        : Colors.black.withValues(alpha: 0.1);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Frequently Asked Questions',
          style: AppTheme.headingStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
        const SizedBox(height: 10),
        Divider(height: 1, thickness: 1, color: dividerColor),
        for (int i = 0; i < _faqs.length; i++) ...[
          Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              tilePadding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
              childrenPadding: const EdgeInsets.only(bottom: 14, left: 2, right: 8),
              iconColor: AppTheme.actionBlue,
              collapsedIconColor: subTextColor,
              title: Text(
                _faqs[i].q,
                style: AppTheme.bodyStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: textColor,
                ),
              ),
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    _faqs[i].a,
                    style: AppTheme.bodyStyle(
                      fontSize: 13,
                      color: subTextColor,
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Divider(height: 1, thickness: 1, color: dividerColor),
        ],
      ],
    );
  }
}
