import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/providers/navigation_provider.dart';
import '../../../../core/providers/theme_provider.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/helpers/ui_helper.dart';
import '../widgets/activity_gallery.dart';
import '../widgets/animated_stat_counter.dart';
import '../widgets/animated_typing_role.dart';
import '../../../../shared/widgets/back_to_top_button.dart';
import '../widgets/career_timeline.dart';
import '../../../../shared/widgets/responsive_navbar.dart';
import '../../../../shared/widgets/scroll_progress_indicator.dart';
import '../../../about/presentation/screens/about_section.dart';
import '../../../contact/presentation/screens/contact_section.dart';
import '../../../pricing/presentation/screens/pricing_section.dart';
import '../../../legal/presentation/screens/privacy_policy_screen.dart';
import '../../../projects/presentation/screens/projects_section.dart';
import '../../../services/presentation/screens/services_screen.dart';
import '../../../skills/presentation/screens/skills_section.dart';
import '../../../legal/presentation/screens/terms_conditions_screen.dart';

class HomeSection extends ConsumerStatefulWidget {
  const HomeSection({super.key});

  @override
  ConsumerState<HomeSection> createState() => _HomeSectionState();
}

class _HomeSectionState extends ConsumerState<HomeSection> {
  final ScrollController _scrollController = ScrollController();

  final GlobalKey _homeKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _skillsKey = GlobalKey();
  final GlobalKey _journeyKey = GlobalKey();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _servicesKey = GlobalKey();
  final GlobalKey _pricingKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  void _scrollToSection(NavigationSection section) {
    GlobalKey targetKey;
    switch (section) {
      case NavigationSection.home:
        targetKey = _homeKey;
        break;
      case NavigationSection.about:
        targetKey = _aboutKey;
        break;
      case NavigationSection.skills:
        targetKey = _skillsKey;
        break;
      case NavigationSection.journey:
        targetKey = _journeyKey;
        break;
      case NavigationSection.projects:
        targetKey = _projectsKey;
        break;
      case NavigationSection.services:
        targetKey = _servicesKey;
        break;
      case NavigationSection.pricing:
        targetKey = _pricingKey;
        break;
      case NavigationSection.contact:
        targetKey = _contactKey;
        break;
    }

    final context = targetKey.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = ref.watch(themeModeProvider) == ThemeMode.dark;

    return Scaffold(
      appBar: ResponsiveNavbar(
        onSectionSelected: _scrollToSection,
        scrollController: _scrollController,
      ),
      endDrawer: _buildMenu(context, isDark),
      body: Container(
        color: isDark ? AppTheme.deepDarkBackground : const Color(0xFFF8FAFC),
        child: Stack(
          children: [
            SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  const SizedBox(height: AppTheme.spaceSection),

                  // HERO SECTION
                  Container(
                    key: _homeKey,
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      children: [
                        // Clean Framed Portrait (No Neon Blurred Shadows)
                        Container(
                          width: 130,
                          height: 130,
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isDark
                                  ? AppTheme.actionBlue.withValues(alpha: 0.5)
                                  : AppTheme.actionBlue,
                              width: 2,
                            ),
                          ),
                          child: ClipOval(
                            child: Image.asset(
                              'assets/images/sagar_borkar_Sg.webp',
                              width: 122,
                              height: 122,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  color: AppTheme.actionBlue.withValues(
                                    alpha: 0.1,
                                  ),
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

                        const SizedBox(height: 20),

                        // Rotating Role Transition Widget
                        const RotatingRoleWidget(),

                        const SizedBox(height: 18),

                        // Greeting / Name Header (Space Grotesk, No Emojis)
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            'Sagar Borkar',
                            maxLines: 1,
                            style: AppTheme.headingStyle(
                              fontSize: 34,
                              fontWeight: FontWeight.bold,
                              color: isDark
                                  ? Colors.white
                                  : AppTheme.lightTextPrimary,
                              letterSpacing: -0.5,
                            ),
                          ),
                        ),

                        const SizedBox(height: 12),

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
                                  : AppTheme.lightTextPrimary.withValues(
                                      alpha: 0.75,
                                    ),
                              height: 1.5,
                            ),
                          ),
                        ),

                        const SizedBox(height: 28),

                        // Consolidated 2 Hero CTAs (Replacing 6 Buttons)
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final isMobile = constraints.maxWidth < 460;
                            return Wrap(
                              spacing: 14,
                              runSpacing: 12,
                              alignment: WrapAlignment.center,
                              children: [
                                // Primary CTA: Explore Featured Work
                                SizedBox(
                                  width: isMobile ? double.infinity : null,
                                  child: ElevatedButton.icon(
                                    onPressed: () {
                                      ref
                                              .read(
                                                activeSectionProvider.notifier,
                                              )
                                              .state =
                                          NavigationSection.projects;
                                      _scrollToSection(
                                        NavigationSection.projects,
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppTheme.actionBlue,
                                      foregroundColor: Colors.white,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 24,
                                        vertical: 14,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      elevation: 0,
                                    ),
                                    icon: const Icon(
                                      Icons.arrow_downward_rounded,
                                      size: 18,
                                    ),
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
                                // Secondary CTA: Discuss a Project
                                SizedBox(
                                  width: isMobile ? double.infinity : null,
                                  child: OutlinedButton.icon(
                                    onPressed: () {
                                      ref
                                              .read(
                                                activeSectionProvider.notifier,
                                              )
                                              .state =
                                          NavigationSection.contact;
                                      UiHelper.navigateWithSlideTransition(
                                        context,
                                        const ContactSection(),
                                      );
                                    },
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: isDark
                                          ? Colors.white
                                          : AppTheme.actionBlue,
                                      side: BorderSide(
                                        color: isDark
                                            ? Colors.white.withValues(
                                                alpha: 0.25,
                                              )
                                            : AppTheme.actionBlue,
                                        width: 1.5,
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 24,
                                        vertical: 14,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                    icon: const Icon(
                                      Icons.chat_bubble_outline_rounded,
                                      size: 18,
                                    ),
                                    label: Text(
                                      'Discuss a Project',
                                      style: AppTheme.bodyStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14,
                                        color: isDark
                                            ? Colors.white
                                            : AppTheme.actionBlue,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: AppTheme.spaceSection),

                  // FEATURED PRODUCT SPOTLIGHT (SocialProX)
                  Container(
                    key: _projectsKey,
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    child: _buildFeaturedProjectCard(context, isDark),
                  ),

                  const SizedBox(height: AppTheme.spaceSection),

                  // SERVICES CARD ("What I Can Build")
                  Container(
                    key: _servicesKey,
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    child: _buildServicesCard(context, isDark),
                  ),

                  const SizedBox(height: AppTheme.spaceCardDesktop),

                  // PRICING CARD ("View Pricing & Packages")
                  Container(
                    key: _pricingKey,
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    child: _buildPricingCard(context, isDark),
                  ),

                  const SizedBox(height: AppTheme.spaceSection),

                  // ABOUT & ENGINEERING APPROACH SECTION
                  Container(
                    key: _aboutKey,
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    child: _buildAboutSection(context, isDark),
                  ),

                  const SizedBox(height: AppTheme.spaceSection),

                  // VERIFIED METRICS & TECH STATS
                  Container(
                    key: _skillsKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Text(
                            'Verified Engineering Metrics',
                            style: AppTheme.headingStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: isDark
                                  ? Colors.white
                                  : AppTheme.lightTextPrimary,
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        const AnimatedStatCounterGrid(),
                      ],
                    ),
                  ),

                  const SizedBox(height: AppTheme.spaceSection),

                  // CAREER TIMELINE SECTION
                  const CareerTimelineWidget(),

                  const SizedBox(height: AppTheme.spaceSection),

                  // JOURNEY & ACHIEVEMENTS GALLERY SECTION
                  Container(
                    key: _journeyKey,
                    child: const ActivityGalleryWidget(),
                  ),

                  const SizedBox(height: AppTheme.spaceSection),

                  // CLIENT TESTIMONIAL
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    child: _buildTestimonialCard(isDark),
                  ),

                  const SizedBox(height: AppTheme.spaceSection),

                  // CONNECT / CONTACT SECTION
                  Container(
                    key: _contactKey,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Connect & Inquire',
                          style: AppTheme.headingStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: isDark
                                ? Colors.white
                                : AppTheme.lightTextPrimary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Available for mobile app development contracts, freelance collaborations, and technical consultations.',
                          style: AppTheme.bodyStyle(
                            fontSize: 14,
                            color: isDark ? Colors.white70 : Colors.black54,
                          ),
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton.icon(
                          onPressed: () {
                            ref.read(activeSectionProvider.notifier).state =
                                NavigationSection.contact;
                            UiHelper.navigateWithSlideTransition(
                              context,
                              const ContactSection(),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.actionBlue,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 14,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            elevation: 0,
                          ),
                          icon: const Icon(Icons.send_rounded, size: 18),
                          label: Text(
                            'Start a Project Consultation',
                            style: AppTheme.bodyStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(height: 28),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: [
                            UiHelper.socialButton(
                              text: 'LinkedIn',
                              icon: Icons.work,
                              url: AppConstants.linkedinUrl,
                            ),
                            UiHelper.socialButton(
                              text: 'GitHub',
                              icon: Icons.code,
                              url: AppConstants.githubUrl,
                            ),
                            UiHelper.socialButton(
                              text: 'WhatsApp',
                              icon: Icons.chat,
                              url:
                                  'https://wa.me/${AppConstants.whatsappNumber}?text=Project%20Inquiry%0A%0AHi%20Sagar,%20I%20reviewed%20your%20portfolio%20and%20would%20like%20to%20discuss%20a%20project.',
                            ),
                            UiHelper.socialButton(
                              text: 'Email',
                              icon: Icons.email,
                              url: 'mailto:${AppConstants.emailAddress}',
                            ),
                            UiHelper.socialButton(
                              text: 'Call',
                              icon: Icons.call,
                              url: 'tel:${AppConstants.phoneTel}',
                            ),
                            UiHelper.socialButton(
                              text: 'Instagram',
                              icon: Icons.camera_alt,
                              url: AppConstants.instagramUrl,
                            ),
                            UiHelper.socialButton(
                              text: 'Facebook',
                              icon: Icons.facebook,
                              url: AppConstants.facebookUrl,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: AppTheme.spaceSection),

                  // FOOTER WITH LEGAL LINKS
                  _buildFooter(context, isDark),
                  const SizedBox(height: AppTheme.spaceSection),
                ],
              ),
            ),

            // Vertical Scroll Progress Line along the left edge
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              child: ScrollProgressIndicator(
                scrollController: _scrollController,
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Back To Top Floating Action Button
          BackToTopButton(scrollController: _scrollController),
          const SizedBox(height: 10),
          // Single Floating WhatsApp Action Button
          FloatingActionButton(
            heroTag: 'whatsapp_fab',
            mini: true,
            backgroundColor: AppTheme.whatsappGreen,
            tooltip: 'Chat on WhatsApp',
            onPressed: () {
              UiHelper.launchUrlLink(
                'https://wa.me/${AppConstants.whatsappNumber}?text=Project%20Inquiry%0A%0AHi%20Sagar,%20I%20reviewed%20your%20portfolio%20and%20would%20like%20to%20discuss%20a%20project.',
              );
            },
            child: const Icon(Icons.chat, color: Colors.white),
          ),
        ],
      ),
    );
  }

  // FEATURED PRODUCT CARD: SocialProX
  Widget _buildFeaturedProjectCard(BuildContext context, bool isDark) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.08)
              : Colors.black.withValues(alpha: 0.08),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Badge Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.actionBlue.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  'FEATURED CASE STUDY',
                  style: AppTheme.headingStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.actionBlue,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
              Row(
                children: [
                  Container(
                    width: 7,
                    height: 7,
                    decoration: const BoxDecoration(
                      color: AppTheme.statusGreen,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Production Live',
                    style: AppTheme.bodyStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: AppTheme.statusGreen,
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 16),

          Text(
            'SocialProX — Full-Stack Social Network',
            style: AppTheme.headingStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : AppTheme.lightTextPrimary,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            'Engineered from the ground up using Flutter and Supabase. Features real-time direct messaging, dynamic algorithmic feeds, stories, Cloudinary-powered media compression, and row-level security authentication.',
            style: AppTheme.bodyStyle(
              fontSize: 14,
              color: isDark ? Colors.white70 : Colors.black87,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 18),

          // Tech Stack Pills
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _techChip('Flutter', isDark),
              _techChip('Dart', isDark),
              _techChip('Supabase', isDark),
              _techChip('Cloudinary', isDark),
              _techChip('Riverpod', isDark),
              _techChip('REST APIs', isDark),
            ],
          ),

          const SizedBox(height: 22),

          // Action Buttons
          Wrap(
            spacing: 12,
            runSpacing: 10,
            children: [
              ElevatedButton.icon(
                onPressed: () {
                  ref.read(activeSectionProvider.notifier).state =
                      NavigationSection.projects;
                  UiHelper.navigateWithSlideTransition(
                    context,
                    const ProjectsSection(),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.actionBlue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  elevation: 0,
                ),
                icon: const Icon(Icons.arrow_forward_rounded, size: 16),
                label: Text(
                  'View Case Study',
                  style: AppTheme.bodyStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                    color: Colors.white,
                  ),
                ),
              ),
              OutlinedButton.icon(
                onPressed: () {
                  UiHelper.launchUrlLink(
                    'https://github.com/sagarborkar0888-wq/SocialProX-A-Social-Media-App',
                  );
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: isDark ? Colors.white : AppTheme.actionBlue,
                  side: BorderSide(
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.2)
                        : AppTheme.actionBlue.withValues(alpha: 0.4),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                icon: const Icon(Icons.code_rounded, size: 16),
                label: Text(
                  'Source Code',
                  style: AppTheme.bodyStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                    color: isDark ? Colors.white : AppTheme.actionBlue,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _techChip(String label, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withValues(alpha: 0.05)
            : Colors.black.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.08)
              : Colors.black.withValues(alpha: 0.08),
        ),
      ),
      child: Text(
        label,
        style: AppTheme.bodyStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: isDark ? Colors.white70 : Colors.black87,
        ),
      ),
    );
  }

  // ABOUT & CORE CAPABILITIES
  Widget _buildAboutSection(BuildContext context, bool isDark) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.08)
              : Colors.black.withValues(alpha: 0.08),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'About & Engineering Philosophy',
            style: AppTheme.headingStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : AppTheme.lightTextPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'I build clean, cross-platform applications focused on maintainability, sound architecture, and fluid performance. From architecture design to production release, I deliver end-to-end software solutions.',
            style: AppTheme.bodyStyle(
              fontSize: 14,
              color: isDark ? Colors.white70 : Colors.black87,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 20),
          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth > 580;
              return isWide
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: _capabilityColumn(
                            'Architecture',
                            'Feature-based modular structures, clean separation of concerns, and testable code.',
                            Icons.layers_outlined,
                            isDark,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _capabilityColumn(
                            'State Management',
                            'Riverpod-driven reactive architectures with predictable, immutable state flows.',
                            Icons.sync_alt_rounded,
                            isDark,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _capabilityColumn(
                            'Backend & Cloud',
                            'Supabase real-time integrations, REST APIs, authentication, and Cloudinary media pipelines.',
                            Icons.cloud_outlined,
                            isDark,
                          ),
                        ),
                      ],
                    )
                  : Column(
                      children: [
                        _capabilityColumn(
                          'Architecture',
                          'Feature-based modular structures, clean separation of concerns, and testable code.',
                          Icons.layers_outlined,
                          isDark,
                        ),
                        const SizedBox(height: 14),
                        _capabilityColumn(
                          'State Management',
                          'Riverpod-driven reactive architectures with predictable, immutable state flows.',
                          Icons.sync_alt_rounded,
                          isDark,
                        ),
                        const SizedBox(height: 14),
                        _capabilityColumn(
                          'Backend & Cloud',
                          'Supabase real-time integrations, REST APIs, authentication, and Cloudinary media pipelines.',
                          Icons.cloud_outlined,
                          isDark,
                        ),
                      ],
                    );
            },
          ),
          const SizedBox(height: 18),
          TextButton.icon(
            onPressed: () {
              ref.read(activeSectionProvider.notifier).state =
                  NavigationSection.about;
              UiHelper.navigateWithSlideTransition(
                context,
                const AboutSection(),
              );
            },
            icon: const Icon(
              Icons.arrow_forward_rounded,
              size: 16,
              color: AppTheme.actionBlue,
            ),
            label: Text(
              'Read Full Autobiography & Core Story',
              style: AppTheme.bodyStyle(
                fontWeight: FontWeight.w600,
                fontSize: 13,
                color: AppTheme.actionBlue,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _capabilityColumn(
    String title,
    String desc,
    IconData icon,
    bool isDark,
  ) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withValues(alpha: 0.03)
            : Colors.black.withValues(alpha: 0.02),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.05)
              : Colors.black.withValues(alpha: 0.05),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppTheme.actionBlue, size: 22),
          const SizedBox(height: 8),
          Text(
            title,
            style: AppTheme.headingStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : AppTheme.lightTextPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            desc,
            style: AppTheme.bodyStyle(
              fontSize: 12,
              color: isDark ? Colors.white60 : Colors.black54,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  // SERVICES CARD: WHAT I CAN BUILD
  Widget _buildServicesCard(BuildContext context, bool isDark) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.08)
              : Colors.black.withValues(alpha: 0.08),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTheme.actionBlue.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.layers_outlined,
                  color: AppTheme.actionBlue,
                  size: 26,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Development Services',
                      style: AppTheme.headingStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : AppTheme.lightTextPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Cross-Platform Mobile Apps • Custom UI Systems • Performance Optimization',
                      style: AppTheme.bodyStyle(
                        fontSize: 13,
                        color: isDark ? Colors.white70 : Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            'Specializing in architecting full-lifecycle Flutter applications for iOS, Android, and Web with clean state management, modular architecture, and seamless cloud integrations.',
            style: AppTheme.bodyStyle(
              fontSize: 14,
              color: isDark ? Colors.white70 : Colors.black87,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () {
              ref.read(activeSectionProvider.notifier).state =
                  NavigationSection.services;
              UiHelper.navigateWithSlideTransition(
                context,
                const ServicesScreen(),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.actionBlue,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(
                horizontal: 22,
                vertical: 14,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              elevation: 0,
            ),
            icon: const Icon(Icons.arrow_forward_rounded, size: 18),
            label: Text(
              'What I Can Build',
              style: AppTheme.bodyStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // PRICING CARD: VIEW PRICING & PACKAGES
  Widget _buildPricingCard(BuildContext context, bool isDark) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.08)
              : Colors.black.withValues(alpha: 0.08),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTheme.actionBlue.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.request_quote_outlined,
                  color: AppTheme.actionBlue,
                  size: 26,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Pricing Packages & Estimates',
                      style: AppTheme.headingStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : AppTheme.lightTextPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Starter (2–4 Screens) • Standard (5–10) • Advanced (11–20+) • Custom',
                      style: AppTheme.bodyStyle(
                        fontSize: 13,
                        color: isDark ? Colors.white70 : Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            'Transparent development packages with deliverables checklists, fixed-scope tiers, and an interactive cost estimator for custom client projects.',
            style: AppTheme.bodyStyle(
              fontSize: 14,
              color: isDark ? Colors.white70 : Colors.black87,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 20),
          OutlinedButton.icon(
            onPressed: () {
              UiHelper.navigateWithSlideTransition(
                context,
                const PricingSection(),
              );
            },
            style: OutlinedButton.styleFrom(
              foregroundColor: isDark ? Colors.white : AppTheme.actionBlue,
              side: BorderSide(
                color: isDark
                    ? Colors.white.withValues(alpha: 0.25)
                    : AppTheme.actionBlue,
                width: 1.5,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 22,
                vertical: 14,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            icon: const Icon(Icons.arrow_forward_rounded, size: 18),
            label: Text(
              'View Pricing & Packages',
              style: AppTheme.bodyStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: isDark ? Colors.white : AppTheme.actionBlue,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // CLIENT TESTIMONIAL CARD
  Widget _buildTestimonialCard(bool isDark) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.08)
              : Colors.black.withValues(alpha: 0.08),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.format_quote_rounded,
            color: AppTheme.actionBlue,
            size: 30,
          ),
          const SizedBox(height: 8),
          Text(
            '“Clean UI, well-structured architecture, and smooth performance. Impressive engineering discipline.”',
            style: AppTheme.headingStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: isDark ? Colors.white : AppTheme.lightTextPrimary,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            '— Client & Collaborator Feedback',
            style: AppTheme.bodyStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppTheme.actionBlue,
            ),
          ),
        ],
      ),
    );
  }

  // MINIMAL EDITORIAL FOOTER
  Widget _buildFooter(BuildContext context, bool isDark) {
    return Column(
      children: [
        Text(
          'Available for freelance & contract roles • Response within 24 hours',
          textAlign: TextAlign.center,
          style: AppTheme.bodyStyle(
            fontSize: 13,
            color: isDark ? Colors.white70 : Colors.black54,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 14),
        // Relocated Legal Links in Footer
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _footerLegalLink(
              context,
              'Privacy Policy',
              const PrivacyPolicyScreen(),
              isDark,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                '•',
                style: TextStyle(
                  color: isDark ? Colors.white30 : Colors.black26,
                ),
              ),
            ),
            _footerLegalLink(
              context,
              'Terms & Conditions',
              const TermsConditionsScreen(),
              isDark,
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          '© 2026 Sagar Borkar. All rights reserved.',
          textAlign: TextAlign.center,
          style: AppTheme.bodyStyle(
            fontSize: 12,
            color: isDark ? Colors.white38 : Colors.black38,
          ),
        ),
      ],
    );
  }

  Widget _footerLegalLink(
    BuildContext context,
    String text,
    Widget page,
    bool isDark,
  ) {
    return GestureDetector(
      onTap: () {
        UiHelper.navigateWithSlideTransition(context, page);
      },
      child: Text(
        text,
        style: AppTheme.bodyStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: isDark ? Colors.white70 : AppTheme.actionBlue,
        ),
      ),
    );
  }

  // CLEAN DRAWER MENU (No Emojis)
  Widget _buildMenu(BuildContext context, bool isDark) {
    return Drawer(
      child: Container(
        color: isDark ? AppTheme.deepDarkBackground : const Color(0xFFF8FAFC),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    ClipOval(
                      child: Image.asset(
                        'assets/images/sagar_borkar_Sg.webp',
                        width: 36,
                        height: 36,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const CircleAvatar(
                            radius: 18,
                            child: Icon(Icons.person_rounded, size: 18),
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      'Sagar Borkar',
                      style: AppTheme.headingStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : AppTheme.lightTextPrimary,
                      ),
                    ),
                  ],
                ),
                IconButton(
                  icon: Icon(
                    Icons.close,
                    color: isDark ? Colors.white : Colors.black,
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
            const SizedBox(height: 24),
            _menuItem(context, 'Features & Services', const ServicesScreen(), isDark),
            _menuItem(context, 'Skills & Tools', const SkillsSection(), isDark),
            _menuItem(context, 'Projects & Work', const ProjectsSection(), isDark),
            _menuItem(context, 'About Me', const AboutSection(), isDark),
            _menuItem(context, 'Pricing Packages', const PricingSection(), isDark),
            _menuItem(context, 'Contact & Inquire', const ContactSection(), isDark),
            const SizedBox(height: 18),
            Divider(color: isDark ? Colors.white12 : Colors.black12),
            const SizedBox(height: 8),
            _menuItem(
              context,
              'Privacy Policy',
              const PrivacyPolicyScreen(),
              isDark,
            ),
            _menuItem(
              context,
              'Terms & Conditions',
              const TermsConditionsScreen(),
              isDark,
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuItem(
    BuildContext context,
    String text,
    Widget page,
    bool isDark,
  ) {
    return InkWell(
      onTap: () {
        Navigator.pop(context);
        UiHelper.navigateWithSlideTransition(context, page);
      },
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        margin: const EdgeInsets.symmetric(vertical: 2),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: isDark
              ? Colors.white.withValues(alpha: 0.04)
              : Colors.black.withValues(alpha: 0.03),
        ),
        child: Text(
          text,
          style: AppTheme.bodyStyle(
            fontSize: 15,
            color: isDark ? Colors.white : AppTheme.lightTextPrimary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
