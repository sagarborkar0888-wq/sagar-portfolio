import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/app_theme.dart';
import 'animated_typing_role.dart';
import 'hero_dot_pattern.dart';
import 'hero_floating_chip.dart';
import 'hero_wave_lines.dart';

class _ChipConfig {
  final IconData icon;
  final String label;
  final double dxOffset;
  final double dyOffset;
  final double phase;

  const _ChipConfig({
    required this.icon,
    required this.label,
    required this.dxOffset,
    required this.dyOffset,
    required this.phase,
  });
}

/// Editorial Hero section with large parallax typography behind a clean framed
/// portrait, staggered/floating tech icon chips, rotating role, and 2 CTAs.
class HomeHeroSection extends StatefulWidget {
  final ScrollController scrollController;
  final bool isDark;
  final VoidCallback onExploreWork;
  final VoidCallback onDiscussProject;

  const HomeHeroSection({
    super.key,
    required this.scrollController,
    required this.isDark,
    required this.onExploreWork,
    required this.onDiscussProject,
  });

  @override
  State<HomeHeroSection> createState() => _HomeHeroSectionState();
}

class _HomeHeroSectionState extends State<HomeHeroSection>
    with TickerProviderStateMixin, RouteAware {
  late final AnimationController _entranceController;
  late final AnimationController _floatController;
  late final AnimationController _waveController;
  final ValueNotifier<double> _parallaxOffset = ValueNotifier<double>(0.0);

  bool _precached = false;
  bool _disableAnimations = false;
  bool _isRouteCovered = false;
  ModalRoute<void>? _subscribedRoute;

  static const double _heroVisibilityThreshold = 520.0;

  static const List<_ChipConfig> _desktopChips = [
    _ChipConfig(
      icon: Icons.code,
      label: 'Clean Code',
      dxOffset: -128,
      dyOffset: -66,
      phase: 0.0,
    ),
    _ChipConfig(
      icon: Icons.phone_android,
      label: 'Mobile Apps',
      dxOffset: -152,
      dyOffset: 0,
      phase: 1.1,
    ),
    _ChipConfig(
      icon: Icons.storage_outlined,
      label: 'Database',
      dxOffset: -128,
      dyOffset: 66,
      phase: 2.2,
    ),
    _ChipConfig(
      icon: Icons.cloud_outlined,
      label: 'Cloud & APIs',
      dxOffset: 128,
      dyOffset: -66,
      phase: 0.7,
    ),
    _ChipConfig(
      icon: Icons.brush_outlined,
      label: 'Material 3 UI',
      dxOffset: 152,
      dyOffset: 0,
      phase: 1.8,
    ),
    _ChipConfig(
      icon: Icons.rocket_launch_outlined,
      label: 'Production',
      dxOffset: 128,
      dyOffset: 66,
      phase: 2.9,
    ),
  ];

  static const List<_ChipConfig> _mobileChips = [
    _ChipConfig(
      icon: Icons.code,
      label: 'Clean Code',
      dxOffset: -94,
      dyOffset: -58,
      phase: 0.0,
    ),
    _ChipConfig(
      icon: Icons.phone_android,
      label: 'Mobile Apps',
      dxOffset: -114,
      dyOffset: 0,
      phase: 1.1,
    ),
    _ChipConfig(
      icon: Icons.storage_outlined,
      label: 'Database',
      dxOffset: -94,
      dyOffset: 58,
      phase: 2.2,
    ),
    _ChipConfig(
      icon: Icons.cloud_outlined,
      label: 'Cloud & APIs',
      dxOffset: 94,
      dyOffset: -58,
      phase: 0.7,
    ),
    _ChipConfig(
      icon: Icons.brush_outlined,
      label: 'Material 3 UI',
      dxOffset: 114,
      dyOffset: 0,
      phase: 1.8,
    ),
    _ChipConfig(
      icon: Icons.rocket_launch_outlined,
      label: 'Production',
      dxOffset: 94,
      dyOffset: 58,
      phase: 2.9,
    ),
  ];

  @override
  void initState() {
    super.initState();

    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3800),
    );

    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    );

    widget.scrollController.addListener(_onScroll);
    _entranceController.forward();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_precached) {
      _precached = true;
      precacheImage(
        const AssetImage('assets/images/sagar_borkar_Sg.webp'),
        context,
      );
    }

    final reducedMotion = MediaQuery.disableAnimationsOf(context);
    if (reducedMotion != _disableAnimations) {
      _disableAnimations = reducedMotion;
    }

    if (_disableAnimations) {
      _entranceController.value = 1.0;
      _floatController.stop();
      _waveController.stop();
    } else {
      _syncLoopAnimations();
    }

    final route = ModalRoute.of(context);
    if (route != null && route != _subscribedRoute) {
      if (_subscribedRoute != null) {
        appRouteObserver.unsubscribe(this);
      }
      _subscribedRoute = route;
      appRouteObserver.subscribe(this, route);
    }
  }

  void _syncLoopAnimations() {
    final offset = widget.scrollController.hasClients
        ? widget.scrollController.offset
        : 0.0;
    final shouldRun =
        !_disableAnimations && !_isRouteCovered && offset < _heroVisibilityThreshold;

    if (shouldRun) {
      if (!_floatController.isAnimating) _floatController.repeat();
      if (!_waveController.isAnimating) _waveController.repeat();
    } else {
      if (_floatController.isAnimating) _floatController.stop();
      if (_waveController.isAnimating) _waveController.stop();
    }
  }

  @override
  void didPushNext() {
    _isRouteCovered = true;
    _syncLoopAnimations();
  }

  @override
  void didPopNext() {
    _isRouteCovered = false;
    _syncLoopAnimations();
  }

  void _onScroll() {
    if (!widget.scrollController.hasClients) return;
    final offset = widget.scrollController.offset;

    _syncLoopAnimations();

    // Update parallax ValueNotifier only when visible and delta is meaningful
    if (_isRouteCovered) return;
    final clamped = offset.clamp(0.0, _heroVisibilityThreshold);
    if ((clamped - _parallaxOffset.value).abs() >= 0.5) {
      _parallaxOffset.value = clamped;
    }
  }

  @override
  void dispose() {
    appRouteObserver.unsubscribe(this);
    widget.scrollController.removeListener(_onScroll);
    _entranceController.dispose();
    _floatController.dispose();
    _waveController.dispose();
    _parallaxOffset.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.isDark;

    return Stack(
      children: [
        Positioned.fill(child: HeroDotPattern(isDark: isDark)),
        LayoutBuilder(
          builder: (context, constraints) {
            final isDesktop = constraints.maxWidth >= 680;
            final stageHeight = isDesktop ? 200.0 : 176.0;
            final photoSize = isDesktop ? 160.0 : 136.0;
            final chips = isDesktop ? _desktopChips : _mobileChips;

            return Padding(
              padding: EdgeInsets.fromLTRB(16, isDesktop ? 8 : 4, 16, 0),
              child: Column(
                children: [
                  // VISUAL STAGE: Waves + Large Name Behind Portrait + Floating Icon Chips
                  SizedBox(
                    height: stageHeight,
                    width: double.infinity,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // 0. Flowing Sine-Wave Lines across hero width behind name & photo
                        Positioned.fill(
                          child: HeroWaveLines(
                            animation: _waveController,
                            isDark: isDark,
                            isDesktop: isDesktop,
                          ),
                        ),

                        // 1. Background Giant Name with Load Entrance + Scroll Parallax
                        _buildBackgroundName(isDark, isDesktop),

                        // 2. Foreground Clean Cut Portrait Frame (Scale 0.96 -> 1 + Fade)
                        _buildPortraitFrame(isDark, photoSize),

                        // 3. Staggered + Gently Floating Icon Chips
                        ...List.generate(chips.length, (index) {
                          return _buildAnimatedChip(
                            chip: chips[index],
                            index: index,
                            isDesktop: isDesktop,
                            isDark: isDark,
                          );
                        }),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Existing Rotating Role Transition Widget
                  const RotatingRoleWidget(),

                  const SizedBox(height: 14),

                  // Foreground Name Heading for crisp accessibility & hierarchy
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      'Sagar Borkar',
                      maxLines: 1,
                      style: AppTheme.headingStyle(
                        fontSize: isDesktop ? 34 : 28,
                        fontWeight: FontWeight.bold,
                        color: isDark
                            ? Colors.white
                            : AppTheme.lightTextPrimary,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Subtitle Value Proposition
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 620),
                    child: Text(
                      'Full-Stack Cross-Platform Mobile Engineer & Founder of SocialProX.\nArchitecting robust, production-grade applications with clean code, scalable state management, and fluid user experiences.',
                      textAlign: TextAlign.center,
                      style: AppTheme.bodyStyle(
                        fontSize: 15,
                        color: isDark
                            ? Colors.white70
                            : AppTheme.lightTextPrimary.withValues(alpha: 0.75),
                        height: 1.5,
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Existing 2 Hero CTAs (Stacked on mobile, side by side on desktop)
                  _buildCtaButtons(isDark, constraints.maxWidth < 460),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildBackgroundName(bool isDark, bool isDesktop) {
    final nameFade = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.0, 0.52, curve: Curves.easeOutCubic),
    );
    final nameSlide = Tween<Offset>(
      begin: const Offset(0, 0.14),
      end: Offset.zero,
    ).animate(nameFade);

    final bgNameColor = isDark
        ? Colors.white.withValues(alpha: 0.06)
        : AppTheme.lightTextPrimary.withValues(alpha: 0.06);

    return RepaintBoundary(
      child: ValueListenableBuilder<double>(
        valueListenable: _parallaxOffset,
        builder: (context, scrollOffset, child) {
          return Transform.translate(
            offset: Offset(0, scrollOffset * 0.22),
            child: child,
          );
        },
        child: FadeTransition(
          opacity: nameFade,
          child: SlideTransition(
            position: nameSlide,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  'SAGAR BORKAR',
                  maxLines: 1,
                  textAlign: TextAlign.center,
                  style: AppTheme.headingStyle(
                    fontSize: isDesktop ? 104 : 64,
                    fontWeight: FontWeight.w800,
                    color: bgNameColor,
                    letterSpacing: isDesktop ? 4.0 : 2.0,
                    height: 1.0,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPortraitFrame(bool isDark, double size) {
    final photoAnim = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.05, 0.50, curve: Curves.easeOutCubic),
    );
    final photoScale = Tween<double>(begin: 0.96, end: 1.0).animate(photoAnim);
    final cachePx = (size * 2).round();

    return RepaintBoundary(
      child: FadeTransition(
        opacity: photoAnim,
        child: ScaleTransition(
          scale: photoScale,
          child: Container(
            width: size,
            height: size,
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: isDark ? AppTheme.darkSurface : Colors.white,
              shape: BoxShape.circle,
              border: Border.all(
                color: AppTheme.actionBlue.withValues(alpha: 0.5),
                width: 1,
              ),
            ),
            child: ClipOval(
              child: Image.asset(
                'assets/images/sagar_borkar_Sg.webp',
                width: size - 6,
                height: size - 6,
                cacheWidth: cachePx,
                alignment: const Alignment(0, 0.08),
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: AppTheme.actionBlue.withValues(alpha: 0.08),
                    child: const Icon(
                      Icons.person_rounded,
                      size: 56,
                      color: AppTheme.actionBlue,
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAnimatedChip({
    required _ChipConfig chip,
    required int index,
    required bool isDesktop,
    required bool isDark,
  }) {
    // Stagger 70ms per chip within 900ms controller
    final start = (0.22 + index * 0.08).clamp(0.0, 0.85);
    final end = (start + 0.25).clamp(0.0, 1.0);
    final appearAnim = CurvedAnimation(
      parent: _entranceController,
      curve: Interval(start, end, curve: Curves.easeOutBack),
    );

    return Transform.translate(
      offset: Offset(chip.dxOffset, chip.dyOffset),
      child: RepaintBoundary(
        child: AnimatedBuilder(
          animation: _floatController,
          builder: (context, child) {
            final floatY = _disableAnimations
                ? 0.0
                : math.sin(
                        (_floatController.value * 2 * math.pi) + chip.phase,
                      ) *
                      5.0;
            return Transform.translate(
              offset: Offset(0, floatY),
              child: child,
            );
          },
          child: FadeTransition(
            opacity: appearAnim,
            child: ScaleTransition(
              scale: Tween<double>(begin: 0.85, end: 1.0).animate(appearAnim),
              child: HeroFloatingChip(
                icon: chip.icon,
                tooltip: chip.label,
                isDark: isDark,
                iconSize: isDesktop ? 20.0 : 16.0,
                padding: isDesktop ? 10.0 : 8.0,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCtaButtons(bool isDark, bool stackButtons) {
    return Wrap(
      spacing: 14,
      runSpacing: 12,
      alignment: WrapAlignment.center,
      children: [
        SizedBox(
          width: stackButtons ? double.infinity : null,
          child: ElevatedButton.icon(
            onPressed: widget.onExploreWork,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.actionBlue,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              elevation: 0,
            ),
            icon: const Icon(Icons.arrow_downward_rounded, size: 18),
            label: Text(
              'Explore Featured Work',
              style: AppTheme.bodyStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: Colors.white,
              ),
            ),
          ),
        ),
        SizedBox(
          width: stackButtons ? double.infinity : null,
          child: OutlinedButton.icon(
            onPressed: widget.onDiscussProject,
            style: OutlinedButton.styleFrom(
              foregroundColor: isDark ? Colors.white : AppTheme.actionBlue,
              side: BorderSide(
                color: isDark
                    ? Colors.white.withValues(alpha: 0.25)
                    : AppTheme.actionBlue,
                width: 1.5,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            icon: const Icon(Icons.chat_bubble_outline_rounded, size: 18),
            label: Text(
              'Discuss a Project',
              style: AppTheme.bodyStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: isDark ? Colors.white : AppTheme.actionBlue,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
