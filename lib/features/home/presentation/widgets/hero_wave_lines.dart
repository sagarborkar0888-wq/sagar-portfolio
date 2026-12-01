import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

/// Draws 3 thin flowing sine-wave lines behind the Hero portrait and name.
/// Uses ONE CustomPainter repainted by ONE AnimationController (no setState).
class HeroWaveLines extends StatelessWidget {
  final Animation<double> animation;
  final bool isDark;
  final bool isDesktop;

  const HeroWaveLines({
    super.key,
    required this.animation,
    required this.isDark,
    required this.isDesktop,
  });

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: IgnorePointer(
        child: CustomPaint(
          painter: _HeroWavePainter(
            animation: animation,
            isDark: isDark,
            isDesktop: isDesktop,
          ),
          child: const SizedBox.expand(),
        ),
      ),
    );
  }
}

class _WaveSpec {
  final Color color;
  final double strokeWidth;
  final double amplitude;
  final double cycles;
  final double speedMultiplier;
  final double phaseOffset;
  final double verticalShift;

  const _WaveSpec({
    required this.color,
    required this.strokeWidth,
    required this.amplitude,
    required this.cycles,
    required this.speedMultiplier,
    required this.phaseOffset,
    required this.verticalShift,
  });
}

class _HeroWavePainter extends CustomPainter {
  final Animation<double> animation;
  final bool isDark;
  final bool isDesktop;

  _HeroWavePainter({
    required this.animation,
    required this.isDark,
    required this.isDesktop,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width <= 0 || size.height <= 0) return;

    final neutralColor = (isDark ? Colors.white : AppTheme.lightTextPrimary)
        .withValues(alpha: 0.25);

    final waves = [
      _WaveSpec(
        color: AppTheme.actionBlue.withValues(alpha: 0.40),
        strokeWidth: 2.0,
        amplitude: isDesktop ? 18.0 : 11.0,
        cycles: 1.4,
        speedMultiplier: 1.0,
        phaseOffset: 0.0,
        verticalShift: -6.0,
      ),
      _WaveSpec(
        color: AppTheme.primaryBlue.withValues(alpha: 0.34),
        strokeWidth: 1.6,
        amplitude: isDesktop ? 14.0 : 9.0,
        cycles: 2.1,
        speedMultiplier: -2.0,
        phaseOffset: 0.8,
        verticalShift: 4.0,
      ),
      _WaveSpec(
        color: neutralColor,
        strokeWidth: 1.5,
        amplitude: isDesktop ? 10.0 : 6.0,
        cycles: 2.8,
        speedMultiplier: 1.0,
        phaseOffset: 1.2,
        verticalShift: 0.0,
      ),
    ];

    const step = 9.0;
    final t = animation.value;
    final centerY = size.height / 2;

    for (final wave in waves) {
      final paint = Paint()
        ..color = wave.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = wave.strokeWidth
        ..strokeCap = StrokeCap.round;

      final path = Path();
      final freq = (wave.cycles * 2 * math.pi) / size.width;
      final phase = (t * wave.speedMultiplier * 2 * math.pi) + wave.phaseOffset;

      for (double x = 0; x <= size.width; x += step) {
        final y =
            centerY + wave.verticalShift + math.sin(x * freq + phase) * wave.amplitude;
        if (x == 0) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }

      // Ensure final point reaches right edge cleanly
      final endY = centerY +
          wave.verticalShift +
          math.sin(size.width * freq + phase) * wave.amplitude;
      path.lineTo(size.width, endY);

      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _HeroWavePainter oldDelegate) {
    return oldDelegate.isDark != isDark || oldDelegate.isDesktop != isDesktop;
  }
}
