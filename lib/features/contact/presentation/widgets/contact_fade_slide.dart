import 'package:flutter/material.dart';

/// Single-run 300ms fade + small slide entrance wrapper wrapped in RepaintBoundary.
class ContactFadeSlide extends StatefulWidget {
  final Widget child;
  final Duration delay;

  const ContactFadeSlide({
    super.key,
    required this.child,
    this.delay = Duration.zero,
  });

  @override
  State<ContactFadeSlide> createState() => _ContactFadeSlideState();
}

class _ContactFadeSlideState extends State<ContactFadeSlide>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _offset;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    final curved = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );
    _opacity = curved;
    _offset = Tween<Offset>(
      begin: const Offset(0, 0.04),
      end: Offset.zero,
    ).animate(curved);

    if (widget.delay == Duration.zero) {
      _controller.forward();
    } else {
      Future.delayed(widget.delay, () {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: FadeTransition(
        opacity: _opacity,
        child: SlideTransition(
          position: _offset,
          child: widget.child,
        ),
      ),
    );
  }
}
