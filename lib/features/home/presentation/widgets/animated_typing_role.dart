import 'dart:async';
import 'package:flutter/material.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/app_theme.dart';

class RotatingRoleWidget extends StatefulWidget {
  const RotatingRoleWidget({super.key});

  @override
  State<RotatingRoleWidget> createState() => _RotatingRoleWidgetState();
}

class _RotatingRoleWidgetState extends State<RotatingRoleWidget>
    with RouteAware {
  static const List<String> _roles = [
    'Flutter Developer',
    'Android Developer',
    'Full Stack App Developer',
    'Founder of SocialProX',
  ];

  int _currentIndex = 0;
  Timer? _timer;
  ModalRoute<void>? _subscribedRoute;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route != null && route != _subscribedRoute) {
      if (_subscribedRoute != null) {
        appRouteObserver.unsubscribe(this);
      }
      _subscribedRoute = route;
      appRouteObserver.subscribe(this, route);
    }
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(milliseconds: 2500), (timer) {
      if (mounted) {
        setState(() {
          _currentIndex = (_currentIndex + 1) % _roles.length;
        });
      }
    });
  }

  @override
  void didPushNext() {
    _timer?.cancel();
    _timer = null;
  }

  @override
  void didPopNext() {
    _startTimer();
  }

  @override
  void dispose() {
    appRouteObserver.unsubscribe(this);
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: Theme.of(context).brightness == Brightness.dark
              ? AppTheme.darkSurface.withValues(alpha: 0.7)
              : Colors.white.withValues(alpha: 0.8),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppTheme.actionBlue.withValues(alpha: 0.25),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: AppTheme.statusGreen,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 500),
              transitionBuilder: (Widget child, Animation<double> animation) {
                final slideAnimation = Tween<Offset>(
                  begin: const Offset(0.0, 0.4),
                  end: Offset.zero,
                ).animate(animation);

                return FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: slideAnimation,
                    child: child,
                  ),
                );
              },
              child: Text(
                _roles[_currentIndex],
                key: ValueKey<int>(_currentIndex),
                style: AppTheme.headingStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.actionBlue,
                  letterSpacing: 0.4,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
