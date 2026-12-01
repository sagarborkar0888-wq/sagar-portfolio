import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/helpers/ui_helper.dart';
import '../../../../shared/widgets/scroll_progress_indicator.dart';
import '../widgets/contact_fade_slide.dart';
import '../widgets/contact_faq_list.dart';
import '../widgets/contact_form_card.dart';
import '../widgets/contact_hero.dart';
import '../widgets/contact_info_card.dart';
import '../widgets/contact_primary_cta.dart';
import '../widgets/contact_workflow_card.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _launch(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      if (!mounted) return;
      UiHelper.showSnackbar(context, 'Could not open link');
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark
        ? AppTheme.deepDarkBackground
        : Theme.of(context).scaffoldBackgroundColor;
    final textColor = isDark ? Colors.white : AppTheme.lightTextPrimary;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Text(
          'Contact',
          style: AppTheme.headingStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          CustomScrollView(
            controller: _scrollController,
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 20,
                ),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1080),
                        child: Column(
                          children: [
                            // 1. Editorial Header (Photo, Availability Pulse, Intro, Proof Links)
                            ContactFadeSlide(
                              child: ContactHero(
                                isDark: isDark,
                                onLaunch: _launch,
                              ),
                            ),
                            const SizedBox(height: AppTheme.spaceSection),

                            // 2. Responsive Main Content
                            // Desktop (>= 768px): Contacts left, Form right
                            // Mobile (< 768px): Form first, Contacts below
                            ContactFadeSlide(
                              delay: const Duration(milliseconds: 60),
                              child: LayoutBuilder(
                                builder: (context, constraints) {
                                  if (constraints.maxWidth >= 768) {
                                    return Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          flex: 5,
                                          child: ContactInfoCard(
                                            isDark: isDark,
                                            onLaunch: _launch,
                                          ),
                                        ),
                                        const SizedBox(width: 24),
                                        Expanded(
                                          flex: 6,
                                          child: ContactFormCard(
                                            isDark: isDark,
                                            onLaunch: _launch,
                                          ),
                                        ),
                                      ],
                                    );
                                  }

                                  return Column(
                                    children: [
                                      ContactFormCard(
                                        isDark: isDark,
                                        onLaunch: _launch,
                                      ),
                                      const SizedBox(height: 20),
                                      ContactInfoCard(
                                        isDark: isDark,
                                        onLaunch: _launch,
                                      ),
                                    ],
                                  );
                                },
                              ),
                            ),
                            const SizedBox(height: AppTheme.spaceSection),

                            // 3. How It Works Strip (Card-free with thin dividers)
                            ContactFadeSlide(
                              delay: const Duration(milliseconds: 130),
                              child: ContactWorkflowCard(isDark: isDark),
                            ),
                            const SizedBox(height: AppTheme.spaceSection),

                            // 4. Collapsible FAQ (Thin dividers, no cards)
                            ContactFadeSlide(
                              delay: const Duration(milliseconds: 200),
                              child: ContactFaqList(isDark: isDark),
                            ),
                            const SizedBox(height: AppTheme.spaceSection),

                            // 5. Closing Line & Single Button
                            ContactFadeSlide(
                              delay: const Duration(milliseconds: 260),
                              child: ContactPrimaryCta(
                                isDark: isDark,
                                onLaunch: _launch,
                              ),
                            ),
                            const SizedBox(height: AppTheme.spaceSection),
                          ],
                        ),
                      ),
                    ),
                  ]),
                ),
              ),
            ],
          ),
          Positioned(
            top: 0,
            bottom: 0,
            right: 0,
            child: ScrollProgressIndicator(scrollController: _scrollController),
          ),
        ],
      ),
    );
  }
}
