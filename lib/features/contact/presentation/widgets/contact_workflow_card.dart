import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class ContactWorkflowCard extends StatelessWidget {
  final bool isDark;

  const ContactWorkflowCard({super.key, required this.isDark});

  static const List<({String num, String title, IconData icon})> _steps = [
    (
      num: '01',
      title: 'Tell Me Your Idea',
      icon: Icons.lightbulb_outline,
    ),
    (
      num: '02',
      title: 'Discuss Requirements',
      icon: Icons.forum_outlined,
    ),
    (
      num: '03',
      title: 'Development',
      icon: Icons.code,
    ),
    (
      num: '04',
      title: 'Testing & Refinement',
      icon: Icons.fact_check_outlined,
    ),
    (
      num: '05',
      title: 'Delivery',
      icon: Icons.rocket_launch_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final textColor = isDark ? Colors.white : AppTheme.lightTextPrimary;
    final dividerColor = isDark
        ? Colors.white.withValues(alpha: 0.1)
        : Colors.black.withValues(alpha: 0.1);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Divider(height: 1, thickness: 1, color: dividerColor),
        const SizedBox(height: 20),
        Text(
          'How It Works',
          style: AppTheme.headingStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
        const SizedBox(height: 14),
        LayoutBuilder(
          builder: (context, constraints) {
            final isDesktop = constraints.maxWidth >= 720;
            if (isDesktop) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (int i = 0; i < _steps.length; i++) ...[
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  _steps[i].icon,
                                  size: 15,
                                  color: AppTheme.actionBlue,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  _steps[i].num,
                                  style: AppTheme.headingStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: AppTheme.actionBlue,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 5),
                            Text(
                              _steps[i].title,
                              style: AppTheme.bodyStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: textColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (i < _steps.length - 1)
                      Container(
                        width: 1,
                        height: 40,
                        color: dividerColor,
                      ),
                  ],
                ],
              );
            }

            return Column(
              children: [
                for (int i = 0; i < _steps.length; i++) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Row(
                      children: [
                        Icon(
                          _steps[i].icon,
                          size: 16,
                          color: AppTheme.actionBlue,
                        ),
                        const SizedBox(width: 8),
                        SizedBox(
                          width: 26,
                          child: Text(
                            _steps[i].num,
                            style: AppTheme.headingStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.actionBlue,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            _steps[i].title,
                            style: AppTheme.bodyStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
                              color: textColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (i < _steps.length - 1)
                    Divider(height: 1, thickness: 1, color: dividerColor),
                ],
              ],
            );
          },
        ),
        const SizedBox(height: 20),
        Divider(height: 1, thickness: 1, color: dividerColor),
      ],
    );
  }
}
