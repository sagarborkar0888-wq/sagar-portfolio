# Architecture Refactoring Guide & Active Directory Blueprint

> **Status:** Step 2 Completed. All files moved into modular `features/`, `shared/`, `data/`, and `core/` folders. New routes, constants, services, models, and data sources created without mutating UI screen logic.  
> **Strict Rule:** Zero UI, layout, styling, text, buttons, or screen widget behavior changes made. Import paths cleanly updated. App passes `flutter analyze` with 0 issues.

---

## 1. Current `lib/` Structure & Identified Problems

### Current Structure:
```
lib/
├── app.dart
├── main.dart
├── core/
│   ├── providers/
│   │   ├── navigation_provider.dart
│   │   └── theme_provider.dart
│   └── theme/
│       └── app_theme.dart
├── helpers/
│   └── ui_helper.dart                      <-- 680-line monolithic God Object
├── screens/
│   ├── about_section.dart
│   ├── contact_section.dart
│   ├── footer_section.dart                 <-- Reserved (empty)
│   ├── home_section.dart
│   ├── pricing_section.dart                <-- 1,800+ lines (UI + embedded models + pricing data)
│   ├── privacy_policy_screen.dart          <-- Embedded legal data
│   ├── projects_section.dart               <-- Embedded ProjectItem model & project data list
│   ├── services_screen.dart
│   ├── skills_section.dart                 <-- Embedded skills data
│   └── terms_conditions_screen.dart        <-- Embedded terms data
└── widgets/
    ├── activity_gallery.dart               <-- Feature-specific widget dumped in root widgets/
    ├── animated_stat_counter.dart          <-- Feature-specific widget dumped in root widgets/
    ├── animated_typing_role.dart           <-- Feature-specific widget dumped in root widgets/
    ├── back_to_top_button.dart             <-- Shared global widget
    ├── career_timeline.dart                <-- Feature-specific widget dumped in root widgets/
    ├── journey_achievements_section.dart   <-- Reserved
    ├── responsive_navbar.dart              <-- Shared global widget
    ├── role_badges.dart                    <-- Reserved
    ├── scroll_progress_indicator.dart      <-- Shared global widget
    ├── contact/                            <-- Feature subfolder
    │   ├── contact_action_bar.dart
    │   ├── contact_availability_card.dart
    │   ├── contact_featured_project_card.dart
    │   ├── contact_form_card.dart
    │   ├── contact_hero.dart
    │   ├── contact_info_card.dart
    │   ├── contact_primary_cta.dart
    │   ├── contact_services_grid.dart
    │   └── contact_workflow_card.dart
    ├── legal/                              <-- Feature subfolder
    │   └── legal_section_card.dart
    └── services/                           <-- Feature subfolder
        ├── capability_chips.dart
        ├── service_card.dart
        ├── service_cta.dart
        ├── service_hero.dart
        ├── skill_proficiency.dart
        ├── why_work_with_me.dart
        └── work_process_card.dart
```

### Architectural Problems Identified:

1. **Inconsistent Folder Layout & Fragmented Features:**
   - Screens are placed in a flat `screens/` directory while their corresponding child widgets are split arbitrarily. For instance, `contact_section.dart` is in `screens/`, but its 9 child widgets live in `widgets/contact/`.
   - Feature-specific widgets like `career_timeline.dart`, `activity_gallery.dart`, and `animated_typing_role.dart` are placed directly in `widgets/` alongside truly global shared components like `responsive_navbar.dart` and `back_to_top_button.dart`.

2. **Monolithic Helper (`ui_helper.dart`):**
   - At 680 lines, `ui_helper.dart` violates the Single Responsibility Principle. It combines:
     - Third-party side effects (`url_launcher` handling, `launchUrlLink`)
     - Feedback UI (`showSnackbar`)
     - Route transitions (`navigateWithSlideTransition`)
     - Pre-styled reusable buttons (`socialButton`, `premiumButton`, `glowButton`, `chipButton`)
     - Micro-layout spacers (`verticalSpace`, `horizontalSpace`)
     - Entrance scroll animations (`_ScrollAnimationWidget`, `fadeSlideSection`)
     - Hardcoded business copy and WhatsApp message templates.

3. **Data & Business Models Hardcoded Inside UI Presentation Files:**
   - **Projects:** `ProjectItem` class definition and `projectList` (containing all project descriptions, links, tech stacks) are embedded in [projects_section.dart](file:///c:/Users/borka/sagar_borkar_tech/lib/screens/projects_section.dart).
   - **Pricing:** `pricing_section.dart` exceeds 1,800 lines because all pricing tiers, feature lists, pricing matrices, and WhatsApp message generators are written inside `_PricingSectionState`.
   - **Skills:** `skills` list (names, categories, percentages) is declared inside `_SkillsSectionState` in [skills_section.dart](file:///c:/Users/borka/sagar_borkar_tech/lib/screens/skills_section.dart).
   - **Legal:** 10 privacy clauses and 5 terms clauses are hardcoded as static lists in `privacy_policy_screen.dart` and `terms_conditions_screen.dart`.
   - **External URLs & Contact Info:** WhatsApp number (`918788357452`), email (`sagarborkar0888@email.com`), GitHub, LinkedIn, and Play Store URLs are hardcoded over 30 times across 12 different files.

4. **Absence of Centralized Routing:**
   - No unified route registry or route names (`routes: {}` or dedicated router).
   - Navigation happens via anonymous imperative instantiation (`UiHelper.navigateWithSlideTransition(context, const Screen())`), making deep-linking and web browser history tracking difficult.

---

## 2. Proposed Target Architecture

Following the **Feature-Based Modular Architecture** standard:

```
lib/
├── app.dart
├── main.dart
│
├── core/                                   # App-wide foundational configuration
│   ├── constants/
│   │   ├── app_constants.dart              # Contact details, WhatsApp number, URLs, email
│   │   └── app_strings.dart                # App title, metadata, static slogans
│   ├── providers/
│   │   ├── navigation_provider.dart        # Section state provider
│   │   └── theme_provider.dart             # ThemeMode provider
│   ├── routes/
│   │   └── app_routes.dart                 # Centralized route names and route generator
│   ├── services/
│   │   └── url_launcher_service.dart       # Safe URL, WhatsApp, email launching service
│   └── theme/
│       └── app_theme.dart                  # Colors, typography, component themes
│
├── data/                                   # Data layer: Models & Static Data Sources
│   ├── models/
│   │   ├── project_model.dart              # ProjectItem definition
│   │   ├── pricing_model.dart              # Pricing package & tier definitions
│   │   ├── skill_model.dart                # SkillItem definition
│   │   └── legal_model.dart                # LegalSection definition
│   └── sources/
│       ├── projects_data.dart              # Projects catalog list
│       ├── pricing_data.dart               # Pricing packages & screen tiers
│       ├── skills_data.dart                # Skills list & percentages
│       └── legal_data.dart                 # Privacy policy & Terms clauses
│
├── shared/                                 # Global, reusable UI components
│   ├── helpers/
│   │   └── ui_helper.dart                  # Cleaned UI styling/transition helper
│   └── widgets/
│       ├── responsive_navbar.dart          # Main desktop/mobile responsive navbar
│       ├── scroll_progress_indicator.dart  # Pinned scroll progress line
│       └── back_to_top_button.dart         # Scroll-to-top floating button
│
├── features/                               # Modular Feature Packages
│   ├── home/
│   │   └── presentation/
│   │       ├── screens/
│   │       │   └── home_section.dart
│   │       └── widgets/
│   │           ├── animated_stat_counter.dart
│   │           ├── animated_typing_role.dart
│   │           ├── career_timeline.dart
│   │           └── activity_gallery.dart
│   ├── about/
│   │   └── presentation/
│   │       └── screens/
│   │           └── about_section.dart
│   ├── skills/
│   │   └── presentation/
│   │       └── screens/
│   │           └── skills_section.dart
│   ├── projects/
│   │   └── presentation/
│   │       └── screens/
│   │           └── projects_section.dart
│   ├── services/
│   │   └── presentation/
│   │       ├── screens/
│   │       │   └── services_screen.dart
│   │       └── widgets/
│   │           ├── capability_chips.dart
│   │           ├── service_card.dart
│   │           ├── service_cta.dart
│   │           ├── service_hero.dart
│   │           ├── skill_proficiency.dart
│   │           ├── why_work_with_me.dart
│   │           └── work_process_card.dart
│   ├── pricing/
│   │   └── presentation/
│   │       └── screens/
│   │           └── pricing_section.dart
│   ├── contact/
│   │   └── presentation/
│   │       ├── screens/
│   │       │   └── contact_section.dart
│   │       └── widgets/
│   │           ├── contact_action_bar.dart
│   │           ├── contact_availability_card.dart
│   │           ├── contact_featured_project_card.dart
│   │           ├── contact_form_card.dart
│   │           ├── contact_hero.dart
│   │           ├── contact_info_card.dart
│   │           ├── contact_primary_cta.dart
│   │           ├── contact_services_grid.dart
│   │           └── contact_workflow_card.dart
│   └── legal/
│       └── presentation/
│           ├── screens/
│           │   ├── privacy_policy_screen.dart
│           │   └── terms_conditions_screen.dart
│           └── widgets/
│               └── legal_section_card.dart
│
└── [RESERVED FILES PRESERVED IN EXISTING LOCATIONS]:
    ├── lib/screens/footer_section.dart
    ├── lib/widgets/journey_achievements_section.dart
    └── lib/widgets/role_badges.dart
```

---

## 3. Proposed Navigation Structure (`app_routes.dart`)

To preserve the exact visual look, animations, and slide transitions while establishing centralized route identifiers, `lib/core/routes/app_routes.dart` will be introduced:

```dart
class AppRoutes {
  static const String home = '/';
  static const String about = '/about';
  static const String skills = '/skills';
  static const String projects = '/projects';
  static const String services = '/services';
  static const String pricing = '/pricing';
  static const String contact = '/contact';
  static const String privacyPolicy = '/privacy-policy';
  static const String termsConditions = '/terms-conditions';

  /// Generates the exact custom slide transition route used today
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return _buildPageRoute(const HomeSection(), settings);
      case about:
        return _buildPageRoute(const AboutSection(), settings);
      case skills:
        return _buildPageRoute(const SkillsSection(), settings);
      case projects:
        return _buildPageRoute(const ProjectsSection(), settings);
      case services:
        return _buildPageRoute(const ServicesScreen(), settings);
      case pricing:
        return _buildPageRoute(const PricingSection(), settings);
      case contact:
        return _buildPageRoute(const ContactSection(), settings);
      case privacyPolicy:
        return _buildPageRoute(const PrivacyPolicyScreen(), settings);
      case termsConditions:
        return _buildPageRoute(const TermsConditionsScreen(), settings);
      default:
        return _buildPageRoute(const HomeSection(), settings);
    }
  }

  static PageRouteBuilder _buildPageRoute(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1.0, 0.0),
            end: Offset.zero,
          ).animate(curved),
          child: FadeTransition(opacity: curved, child: child),
        );
      },
      transitionDuration: const Duration(milliseconds: 400),
    );
  }
}
```

*Note: In Step 2, `app_routes.dart` will be created as a ready-to-use foundation without altering existing working screen behavior.*

---

## 4. Strict Constraints & Step 2 Implementation Plan

Upon your approval:
1. **File Relocation Only:** Files will be moved into their corresponding modular directories.
2. **Import Fixing Only:** Existing file contents will NOT be rewritten; only their `import` statements will be updated to reflect the new paths.
3. **New Modular Foundations:** `app_routes.dart`, `app_constants.dart`, and `url_launcher_service.dart` will be added without mutating UI screen logic.
4. **Preserved Files Kept Untouched:** `footer_section.dart`, `journey_achievements_section.dart`, and `role_badges.dart` will remain intact in their original folders.
5. **Continuous Verification:** After moving files, Dart syntax and imports will be verified to confirm 100% build health, then committed and pushed to `architecture-refactor`.
