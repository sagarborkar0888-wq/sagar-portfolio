import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../data/sources/projects_data.dart';
import '../../../../shared/helpers/ui_helper.dart';
import '../../../pricing/presentation/screens/pricing_section.dart';

class ContactHero extends StatefulWidget {
  final bool isDark;
  final void Function(String url) onLaunch;

  const ContactHero({
    super.key,
    required this.isDark,
    required this.onLaunch,
  });

  @override
  State<ContactHero> createState() => _ContactHeroState();
}

class _ContactHeroState extends State<ContactHero>
    with SingleTickerProviderStateMixin, RouteAware {
  late final AnimationController _pulseController;
  late final Animation<double> _pulseScale;
  late final Animation<double> _pulseOpacity;

  bool _precached = false;
  bool _disableAnimations = false;
  bool _isRouteCovered = false;
  ModalRoute<void>? _subscribedRoute;

  static final String? _mockTestPlayStoreUrl = ProjectsData.projects
      .where((p) => p.id == 'mocktestprox')
      .map((p) => p.projectUrl)
      .firstOrNull;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );
    _pulseScale = Tween<double>(begin: 0.88, end: 1.15).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
    _pulseOpacity = Tween<double>(begin: 0.55, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_precached) {
      _precached = true;
      precacheImage(
        const AssetImage('assets/images/sagar_contact_duke.webp'),
        context,
      );
    }

    _disableAnimations = MediaQuery.disableAnimationsOf(context);
    _syncPulse();

    final route = ModalRoute.of(context);
    if (route != null && route != _subscribedRoute) {
      if (_subscribedRoute != null) {
        appRouteObserver.unsubscribe(this);
      }
      _subscribedRoute = route;
      appRouteObserver.subscribe(this, route);
    }
  }

  void _syncPulse() {
    if (_disableAnimations || _isRouteCovered) {
      if (_pulseController.isAnimating) _pulseController.stop();
    } else {
      if (!_pulseController.isAnimating) _pulseController.repeat(reverse: true);
    }
  }

  @override
  void didPushNext() {
    _isRouteCovered = true;
    _syncPulse();
  }

  @override
  void didPopNext() {
    _isRouteCovered = false;
    _syncPulse();
  }

  @override
  void dispose() {
    appRouteObserver.unsubscribe(this);
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.isDark;
    final textColor = isDark ? Colors.white : AppTheme.lightTextPrimary;
    final subTextColor = isDark
        ? Colors.white70
        : AppTheme.lightTextPrimary.withValues(alpha: 0.72);

    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 720;
        final photoSize = isDesktop ? 140.0 : 114.0;

        if (isDesktop) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildAvatar(isDark, photoSize),
              const SizedBox(width: 24),
              Expanded(
                child: _buildTextBlock(
                  context,
                  isDark: isDark,
                  textColor: textColor,
                  subTextColor: subTextColor,
                  centered: false,
                ),
              ),
            ],
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _buildAvatar(isDark, photoSize),
            const SizedBox(height: 12),
            _buildTextBlock(
              context,
              isDark: isDark,
              textColor: textColor,
              subTextColor: subTextColor,
              centered: true,
            ),
          ],
        );
      },
    );
  }

  Widget _buildAvatar(bool isDark, double size) {
    final cachePx = (size * 2).round();
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(2),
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
          'assets/images/sagar_contact_duke.webp',
          width: size - 4,
          height: size - 4,
          cacheWidth: cachePx,
          alignment: const Alignment(0, -0.55),
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Icon(
            Icons.person_outline,
            size: size * 0.45,
            color: AppTheme.actionBlue,
          ),
        ),
      ),
    );
  }

  Widget _buildTextBlock(
    BuildContext context, {
    required bool isDark,
    required Color textColor,
    required Color subTextColor,
    required bool centered,
  }) {
    final align = centered ? TextAlign.center : TextAlign.start;
    final crossAxis =
        centered ? CrossAxisAlignment.center : CrossAxisAlignment.start;

    return Column(
      crossAxisAlignment: crossAxis,
      children: [
        // Availability Badge with Pulsing Dot
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: AppTheme.statusGreen.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: AppTheme.statusGreen.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.check_circle_outline,
                color: AppTheme.statusGreen,
                size: 14,
              ),
              const SizedBox(width: 6),
              RepaintBoundary(
                child: _disableAnimations
                    ? const Icon(
                        Icons.circle,
                        color: AppTheme.statusGreen,
                        size: 7,
                      )
                    : FadeTransition(
                        opacity: _pulseOpacity,
                        child: ScaleTransition(
                          scale: _pulseScale,
                          child: const Icon(
                            Icons.circle,
                            color: AppTheme.statusGreen,
                            size: 7,
                          ),
                        ),
                      ),
              ),
              const SizedBox(width: 7),
              Flexible(
                child: Text(
                  'Available for freelance and collaboration',
                  style: AppTheme.bodyStyle(
                    color: AppTheme.statusGreen,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),

        // Title
        Text(
          "Let's Work Together",
          textAlign: align,
          style: AppTheme.headingStyle(
            fontSize: centered ? 26 : 30,
            fontWeight: FontWeight.bold,
            color: textColor,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 4),

        // Subtitle
        Text(
          'Turning ideas into powerful digital experiences.',
          textAlign: align,
          style: AppTheme.bodyStyle(
            fontSize: 14.5,
            color: subTextColor,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 8),

        // 2-Line Client Intro
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 620),
          child: Text(
            "I'm Sagar, a Flutter developer. I build mobile apps for businesses and startups, from the first screen to the Play Store.",
            textAlign: align,
            style: AppTheme.bodyStyle(
              fontSize: 13.5,
              color: subTextColor,
              height: 1.45,
            ),
          ),
        ),
        const SizedBox(height: 8),

        // Proof Line & "See pricing" Link
        Wrap(
          spacing: 8,
          runSpacing: 6,
          alignment: centered ? WrapAlignment.center : WrapAlignment.start,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.shop_outlined,
                  size: 15,
                  color: AppTheme.actionBlue,
                ),
                const SizedBox(width: 5),
                Text(
                  'Live on the Play Store:',
                  style: AppTheme.bodyStyle(
                    fontSize: 12.5,
                    color: subTextColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            _inlineLink(
              'SocialProX',
              () => widget.onLaunch(AppConstants.socialProXPlayStoreUrl),
            ),
            if (_mockTestPlayStoreUrl != null) ...[
              Text(
                '•',
                style: AppTheme.bodyStyle(fontSize: 12, color: subTextColor),
              ),
              _inlineLink(
                'MockTestProX',
                () => widget.onLaunch(_mockTestPlayStoreUrl!),
              ),
            ],
            Text(
              '•',
              style: AppTheme.bodyStyle(fontSize: 12, color: subTextColor),
            ),
            _inlineLink(
              'See pricing',
              () => UiHelper.navigateWithSlideTransition(
                context,
                const PricingSection(),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _inlineLink(String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(4),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 1),
        child: Text(
          label,
          style: AppTheme.bodyStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
            color: AppTheme.actionBlue,
          ).copyWith(decoration: TextDecoration.underline),
        ),
      ),
    );
  }
}
