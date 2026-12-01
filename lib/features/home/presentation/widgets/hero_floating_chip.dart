import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

/// Thin-bordered rounded icon chip with subtle desktop hover lift (150ms).
class HeroFloatingChip extends StatefulWidget {
  final IconData icon;
  final String tooltip;
  final bool isDark;
  final double iconSize;
  final double padding;

  const HeroFloatingChip({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.isDark,
    this.iconSize = 20.0,
    this.padding = 10.0,
  });

  @override
  State<HeroFloatingChip> createState() => _HeroFloatingChipState();
}

class _HeroFloatingChipState extends State<HeroFloatingChip> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final borderColor = _isHovered
        ? AppTheme.actionBlue.withValues(alpha: 0.65)
        : (widget.isDark
            ? Colors.white.withValues(alpha: 0.14)
            : AppTheme.lightTextPrimary.withValues(alpha: 0.12));

    return Tooltip(
      message: widget.tooltip,
      child: MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeOut,
          transform: Matrix4.translationValues(0, _isHovered ? -4.0 : 0.0, 0),
          padding: EdgeInsets.all(widget.padding),
          decoration: BoxDecoration(
            color: widget.isDark ? AppTheme.darkSurface : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: borderColor, width: 1),
          ),
          child: Icon(
            widget.icon,
            size: widget.iconSize,
            color: AppTheme.actionBlue,
          ),
        ),
      ),
    );
  }
}
