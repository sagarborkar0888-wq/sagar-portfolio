import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

/// Draws a subtle static dot grid pattern once for the Hero background.
class HeroDotPattern extends StatelessWidget {
  final bool isDark;

  const HeroDotPattern({super.key, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: CustomPaint(
        painter: _HeroDotGridPainter(
          dotColor: isDark
              ? Colors.white.withValues(alpha: 0.06)
              : AppTheme.lightTextPrimary.withValues(alpha: 0.06),
        ),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _HeroDotGridPainter extends CustomPainter {
  final Color dotColor;

  const _HeroDotGridPainter({required this.dotColor});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = dotColor
      ..style = PaintingStyle.fill;

    const spacing = 26.0;
    const radius = 1.25;

    for (double y = spacing / 2; y < size.height; y += spacing) {
      for (double x = spacing / 2; x < size.width; x += spacing) {
        canvas.drawCircle(Offset(x, y), radius, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _HeroDotGridPainter oldDelegate) {
    return oldDelegate.dotColor != dotColor;
  }
}
