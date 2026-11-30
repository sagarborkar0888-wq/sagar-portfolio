import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers/navigation_provider.dart';
import '../../core/providers/theme_provider.dart';
import '../../core/theme/app_theme.dart';

class ResponsiveNavbar extends ConsumerStatefulWidget
    implements PreferredSizeWidget {
  final Function(NavigationSection section) onSectionSelected;
  final ScrollController? scrollController;

  const ResponsiveNavbar({
    super.key,
    required this.onSectionSelected,
    this.scrollController,
  });

  @override
  Size get preferredSize => const Size.fromHeight(68);

  @override
  ConsumerState<ResponsiveNavbar> createState() => _ResponsiveNavbarState();
}

class _ResponsiveNavbarState extends ConsumerState<ResponsiveNavbar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _entranceController;
  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;
  late final ValueNotifier<bool> _isScrolledNotifier;

  static const List<NavigationSection> _desktopNavSections = [
    NavigationSection.about,
    NavigationSection.projects,
    NavigationSection.services,
    NavigationSection.pricing,
    NavigationSection.contact,
  ];

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _entranceController,
      curve: Curves.easeOut,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, -0.2),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: Curves.easeOutCubic,
      ),
    );

    _isScrolledNotifier = ValueNotifier<bool>(
      widget.scrollController != null &&
          widget.scrollController!.hasClients &&
          widget.scrollController!.offset > 8,
    );

    widget.scrollController?.addListener(_onScroll);
    _entranceController.forward();
  }

  void _onScroll() {
    if (widget.scrollController == null ||
        !widget.scrollController!.hasClients) {
      return;
    }
    final isScrolled = widget.scrollController!.offset > 8;
    if (_isScrolledNotifier.value != isScrolled) {
      _isScrolledNotifier.value = isScrolled;
    }
  }

  @override
  void dispose() {
    widget.scrollController?.removeListener(_onScroll);
    _isScrolledNotifier.dispose();
    _entranceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final activeSection = ref.watch(activeSectionProvider);
    final isDark = ref.watch(themeModeProvider) == ThemeMode.dark;
    final width = MediaQuery.of(context).size.width;
    final isDesktop = width >= 860;

    return RepaintBoundary(
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: ValueListenableBuilder<bool>(
            valueListenable: _isScrolledNotifier,
            builder: (context, isScrolled, child) {
              return Container(
                height: 68,
                decoration: BoxDecoration(
                  color: isDark
                      ? AppTheme.deepDarkBackground
                      : const Color(0xFFF8FAFC),
                  border: Border(
                    bottom: BorderSide(
                      color: isScrolled
                          ? (isDark
                              ? Colors.white.withValues(alpha: 0.08)
                              : Colors.black.withValues(alpha: 0.08))
                          : Colors.transparent,
                      width: 1,
                    ),
                  ),
                ),
                child: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Left: Name "Sagar Borkar" (always visible, Space Grotesk, bold)
                        InkWell(
                          onTap: () => widget.onSectionSelected(
                            NavigationSection.home,
                          ),
                          hoverColor: Colors.transparent,
                          splashColor: Colors.transparent,
                          child: Text(
                            'Sagar Borkar',
                            style: AppTheme.headingStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                              color: isDark
                                  ? Colors.white
                                  : AppTheme.lightTextPrimary,
                              letterSpacing: -0.3,
                            ),
                          ),
                        ),

                        // Center: Nav Links on Desktop (About, Projects, Services, Pricing, Contact)
                        if (isDesktop)
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: _desktopNavSections.map((section) {
                              final isSelected = activeSection == section;
                              return _DesktopNavLink(
                                label: section.label,
                                isSelected: isSelected,
                                isDark: isDark,
                                onTap: () {
                                  ref
                                          .read(activeSectionProvider.notifier)
                                          .state =
                                      section;
                                  widget.onSectionSelected(section);
                                },
                              );
                            }).toList(),
                          ),

                        // Right: Theme Toggle + 3-Line Menu (Always visible on mobile & desktop)
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Dark / Light Theme Toggle Button with 200ms rotate/fade switch
                            IconButton(
                              tooltip: isDark
                                  ? 'Switch to Light'
                                  : 'Switch to Dark',
                              iconSize: 20,
                              onPressed: () {
                                ref
                                    .read(themeModeProvider.notifier)
                                    .state = isDark
                                    ? ThemeMode.light
                                    : ThemeMode.dark;
                              },
                              icon: AnimatedSwitcher(
                                duration: const Duration(milliseconds: 200),
                                transitionBuilder: (child, animation) {
                                  return RotationTransition(
                                    turns: Tween<double>(
                                      begin: 0.8,
                                      end: 1.0,
                                    ).animate(animation),
                                    child: FadeTransition(
                                      opacity: animation,
                                      child: child,
                                    ),
                                  );
                                },
                                child: Icon(
                                  isDark
                                      ? Icons.light_mode_outlined
                                      : Icons.dark_mode_outlined,
                                  key: ValueKey<bool>(isDark),
                                  color: isDark
                                      ? Colors.white70
                                      : AppTheme.lightTextPrimary,
                                ),
                              ),
                            ),
                            const SizedBox(width: 4),

                            // 3-Line Hamburger Menu Button (Always visible on mobile & desktop)
                            IconButton(
                              tooltip: 'Menu',
                              iconSize: 22,
                              icon: Icon(
                                Icons.menu_rounded,
                                color: isDark
                                    ? Colors.white
                                    : AppTheme.lightTextPrimary,
                              ),
                              onPressed: () {
                                Scaffold.of(context).openEndDrawer();
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _DesktopNavLink extends StatefulWidget {
  final String label;
  final bool isSelected;
  final bool isDark;
  final VoidCallback onTap;

  const _DesktopNavLink({
    required this.label,
    required this.isSelected,
    required this.isDark,
    required this.onTap,
  });

  @override
  State<_DesktopNavLink> createState() => _DesktopNavLinkState();
}

class _DesktopNavLinkState extends State<_DesktopNavLink> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final showAccent = widget.isSelected || _isHovered;
    final textColor = widget.isSelected
        ? AppTheme.actionBlue
        : (widget.isDark
            ? (_isHovered ? Colors.white : Colors.white70)
            : (_isHovered
                ? AppTheme.lightTextPrimary
                : AppTheme.lightTextPrimary.withValues(alpha: 0.75)));

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label,
                style: AppTheme.bodyStyle(
                  fontSize: 14,
                  fontWeight: widget.isSelected
                      ? FontWeight.w600
                      : FontWeight.w500,
                  color: textColor,
                ),
              ),
              const SizedBox(height: 4),
              // Thin accent underline that slides in on hover / active
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOut,
                height: 2,
                width: showAccent ? 20 : 0,
                decoration: BoxDecoration(
                  color: showAccent ? AppTheme.actionBlue : Colors.transparent,
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
