import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class ServiceHero extends StatelessWidget {
  const ServiceHero({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : AppTheme.lightTextPrimary;
    final subTextColor = isDark ? Colors.white70 : const Color(0xFF475569);

    return Column(
      children: [
        // Availability Status Pill
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          decoration: BoxDecoration(
            color: AppTheme.statusGreen.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: AppTheme.statusGreen.withValues(alpha: 0.3),
            ),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.circle, color: AppTheme.statusGreen, size: 9),
              SizedBox(width: 6),
              Text(
                "Available for New Projects",
                style: TextStyle(
                  color: Color(0xFF059669),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Title
        Text(
          "What I Can Build 🚀",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: textColor,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 6),

        // Subtitle
        Text(
          "I build scalable, high-performance digital products.",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 15,
            color: subTextColor,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
