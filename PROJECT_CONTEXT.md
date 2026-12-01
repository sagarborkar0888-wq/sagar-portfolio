# Project Context & Developer Reference Guide

> **MANDATORY RULE FOR FUTURE TASKS:**  
> **Always read this `PROJECT_CONTEXT.md` file FIRST before starting any task, rather than scanning the entire codebase.**  
> After making any code changes, immediately update the relevant sections of this document and add a new entry to the **Changelog**.

---

## 1. Website Overview
- **Owner / Developer:** Sagar Borkar
- **Brand / Platform:** Sagar Borkar Tech & Portfolio / Creator of SocialProX & MockTestProX
- **Purpose:** Personal developer portfolio and freelance services platform showcasing cross-platform mobile and web applications, real-time products, development workflow, service packages, dynamic cost estimation, and direct client inquiry pipelines (WhatsApp & email).
- **Core Technology Stack:**
  - **Framework:** Flutter (Web-targeted, responsive across desktop, tablet, and mobile)
  - **Language:** Dart (SDK ^3.8.1, sound null-safety)
  - **Design System:** Material 3 (`useMaterial3: true`)
  - **State Management:** `flutter_riverpod: ^2.5.1` (`themeModeProvider`, `activeSectionProvider`)
  - **Key Packages:** `cached_network_image`, `url_launcher`, `visibility_detector`
- **Navigation Architecture:**
  - **Dual-Layer Navigation:**
    1. **Single-Page Scrolling (Home):** Desktop `ResponsiveNavbar` links scroll smoothly to section `GlobalKey`s (`_homeKey`, `_aboutKey`, `_skillsKey`, `_journeyKey`, `_projectsKey`, `_servicesKey`, `_contactKey`) using `Scrollable.ensureVisible`.
    2. **Multi-Screen Slide Transitions:** Hero CTA buttons, drawer navigation links, and cross-section CTA buttons push dedicated deep-dive screens (`AboutSection`, `ProjectsSection`, `ServicesScreen`, `PricingSection`, `SkillsSection`, `ContactSection`, `PrivacyPolicyScreen`, `TermsConditionsScreen`) using `UiHelper.navigateWithSlideTransition(context, ScreenWidget)`.

---

## 2. Screens & Navigation Directory

| Screen Name | File Path | Purpose | How Reached |
| :--- | :--- | :--- | :--- |
| **HomeSection** | `lib/features/home/presentation/screens/home_section.dart` | Main single-page portfolio feed with hero greeting, animated role title, quick navigation CTA column, section summaries, career timeline, achievements gallery, client feedback, and floating contact FABs. | Initial application launch (`home: const HomeSection()` in `lib/app.dart`). |
| **AboutSection** | `lib/features/about/presentation/screens/about_section.dart` | Deep-dive autobiography, developer philosophy, mission statement, core capabilities, tech stack badges, "Beyond Code" hobbies, and SocialProX spotlight card. | Slide transition from Home hero button ("🚀 About Me") or Drawer menu item ("About Me"). |
| **SkillsSection** | `lib/features/skills/presentation/screens/skills_section.dart` | Interactive category-filtered skills showcase (All, Frontend, Backend, Tools) with animated percentage progress bars and direct WhatsApp project inquiry CTA buttons. Fully theme-adaptive (light & dark). | Slide transition from Drawer menu item ("Skills"). |
| **ProjectsSection** | `lib/features/projects/presentation/screens/projects_section.dart` | Real-world applications catalog (SocialProX, MockTestProX, Portfolio) with details modal dialogs, technology tags, live status indicators, Google Play Store links, and GitHub links. | Slide transition from Home hero button ("🚀 View Projects"), Drawer menu item ("Projects"), or About screen CTA. |
| **ServicesScreen** | `lib/features/services/presentation/screens/services_screen.dart` | Comprehensive services breakdown (Mobile App Dev, UI/UX Design, Optimization & Maintenance, Launch & Deployment), workflow process, capability chips, and consultation CTA. | Slide transition from Home hero button ("⚡ What I Can Build"), Drawer menu item ("Features"), or Contact services links. |
| **PricingSection** | `lib/features/pricing/presentation/screens/pricing_section.dart` | Transparent pricing packages (Starter, Standard, Advanced, Custom Enterprise), interactive dynamic cost estimator with screen selectors, deliverables checklist, and WhatsApp inquiry quote builder. | Slide transition from Home hero button ("💼 Pricing & Services") or Drawer menu item ("Pricing"). |
| **ContactSection** | `lib/features/contact/presentation/screens/contact_section.dart` | Dedicated inquiry hub with validated project inquiry form (prepares formatted message and launches WhatsApp), direct contact channels, availability card, and workflow steps. | Slide transition from Home hero button ("📩 Contact Me"), Drawer menu item ("Contact Us"), or Services CTA. |
| **PrivacyPolicyScreen** | `lib/features/legal/presentation/screens/privacy_policy_screen.dart` | 10-section legal compliance document detailing user privacy, data collection, cookies, third-party integrations, and user rights. | Slide transition from Home hero legal chip ("🔐 Privacy") or Drawer legal link ("Privacy Policy 🔒"). |
| **TermsConditionsScreen** | `lib/features/legal/presentation/screens/terms_conditions_screen.dart` | 5-section legal terms document detailing terms of use, intellectual property, service limits, disclaimer, and standardized social action buttons. | Slide transition from Home hero legal chip ("📜 Terms") or Drawer legal link ("Terms & Conditions 📜"). |

---

## 3. Design System & Theme (`AppTheme`)

Defined centrally in `lib/core/theme/app_theme.dart`.

### Color Palette Constants

| Constant Name | Hex Value | Primary Role |
| :--- | :--- | :--- |
| `AppTheme.primaryBlue` | `#3B82F6` | Core brand color, primary highlights, gradient start, default primary buttons |
| `AppTheme.secondaryPurple` | `#8B5CF6` | Secondary accent, gradient end, glow borders |
| `AppTheme.accentCyan` | `#06B6D4` | Accent highlight color |
| `AppTheme.accentPink` | `#EC4899` | Secondary accent highlight |
| `AppTheme.actionBlue` | `#2563EB` | High-contrast interactive blue for links, action icons, and primary action buttons |
| `AppTheme.darkBackground` | `#0F0F12` | Standard dark theme scaffold background |
| `AppTheme.deepDarkBackground` | `#090A0F` | Deep dark scaffold background for dedicated detail and legal screens |
| `AppTheme.darkSurface` | `#18181B` | Standard dark theme card and container surface |
| `AppTheme.darkCard` | `#27272A` | Elevated dark card surface |
| `AppTheme.darkCardSurface` | `#0F111A` | Dedicated card surface in contact and services widgets |
| `AppTheme.darkFormSurface` | `#131622` | Surface color for inputs and contact form container |
| `AppTheme.lightTextPrimary` | `#0F172A` | Primary high-contrast text color for light theme mode |
| `AppTheme.statusGreen` | `#10B981` | Status indicators (e.g. "Available for projects" pulse dot) |
| `AppTheme.whatsappGreen` | `#25D366` | Official WhatsApp brand color for WhatsApp CTA buttons |

### Gradients
- `AppTheme.primaryGradient`: Linear gradient from `primaryBlue` (`#3B82F6`) to `secondaryPurple` (`#8B5CF6`).
- `AppTheme.backgroundGradient`: Linear gradient from `#0F0F12` through `#18181C` to `#09090B`.

### Typography
- **Font Package:** `google_fonts: ^6.2.1`
  - **Headings & Display:** `Space Grotesk` (`AppTheme.headingStyle`, tight tracking, bold/semibold weights).
  - **Body & Controls:** `Inter` (`AppTheme.bodyStyle`, high legibility, 1.4-1.5 line heights).
- **Scale:**
  - Headlines: 36px (Large), 28px (Medium / Screen headers), 20–22px (Section titles).
  - Cards & Badges: 16–18px (Card titles), 14px (Body text, input labels), 10–12px (Tags, chips, and timestamps).

### Button Themes (`ThemeData`)
Configured globally in `AppTheme.darkTheme` and `AppTheme.lightTheme`:
- **ElevatedButton:** 
  - Shape: `RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))`
  - Elevation: `4`
  - Padding: `EdgeInsets.symmetric(horizontal: 20, vertical: 12)`
  - Typography: `FontWeight.bold, fontSize: 14`
- **OutlinedButton:**
  - Shape: `RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))`
  - Border: `BorderSide(color: AppTheme.primaryBlue)`
  - Padding: `EdgeInsets.symmetric(horizontal: 20, vertical: 12)`
  - Typography: `FontWeight.bold, fontSize: 14`

---

## 4. Shared Widgets and Helpers

| Component | File Path | Description |
| :--- | :--- | :--- |
| **UiHelper** | `lib/shared/helpers/ui_helper.dart` | Global static utility library providing: <br>• `navigateWithSlideTransition()`: Smooth slide-and-fade page route transition.<br>• `socialButton()`: Gradient container button with icon and URL launcher.<br>• `premiumButton()`: Full-width gradient card button for hero navigation.<br>• `glowButton()`: High-visibility glowing CTA button.<br>• `chipButton()`: Rounded toggleable filter chip.<br>• `animatedCard()`: Hoverable scaling animation container.<br>• `animatedProgressBar()`: Smooth animated loading/progress bar.<br>• `scrollAnimation()` / `fadeSlideSection()`: Visibility-triggered entrance animations.<br>• `showSnackbar()` & `launchUrlLink()`: URL launching and toast notifications. |
| **ResponsiveNavbar** | `lib/shared/widgets/responsive_navbar.dart` | Top navigation bar adapting between desktop horizontal links and mobile hamburger menu, including brand logo and Light/Dark mode switcher. |
| **ScrollProgressIndicator** | `lib/shared/widgets/scroll_progress_indicator.dart` | Vertical glowing progress line pinned to screen edge tracking user scroll position. |
| **BackToTopButton** | `lib/shared/widgets/back_to_top_button.dart` | Floating button that animates in after scrolling down and smoothly scrolls back to top on tap. |
| **ActivityGalleryWidget** | `lib/features/home/presentation/widgets/activity_gallery.dart` | Interactive photo and achievement gallery with category filters and full-screen lightbox modal. |
| **CareerTimelineWidget** | `lib/features/home/presentation/widgets/career_timeline.dart` | Vertical visual timeline displaying milestones, education, and career achievements. |
| **RotatingRoleWidget** | `lib/features/home/presentation/widgets/animated_typing_role.dart` | Animated cycling text widget displaying developer roles with smooth fade transitions. |
| **AnimatedStatCounterGrid** | `lib/features/home/presentation/widgets/animated_stat_counter.dart` | Metric counters (years experience, apps built, code commits) that count up smoothly upon entering view. |
| **LegalSectionCard** | `lib/features/legal/presentation/widgets/legal_section_card.dart` | Standardized numbered card for legal terms and privacy policy clauses. |
| **Services Widgets** | `lib/features/services/presentation/widgets/*` | Modular cards including `ServiceHero`, `ServiceCard`, `WhyWorkWithMeCard`, `WorkProcessCard`, `CapabilityChipsCard`, `SkillProficiencyCard`, and `ServiceCtaSection`. |
| **Contact Widgets** | `lib/features/contact/presentation/widgets/*` | Modular components including `ContactHero`, `ContactInfoCard`, `ContactServicesGrid`, `ContactFeaturedProjectCard`, `ContactAvailabilityCard`, `ContactWorkflowCard`, `ContactFormCard`, `ContactPrimaryCta`, and `ContactActionBar`. |

---

## 5. Reserved / Unused Files (Do NOT Delete)

| File Path | Status | Reason Kept |
| :--- | :--- | :--- |
| `lib/screens/footer_section.dart` | Reserved | Placeholder file reserved for future extracted standalone website footer component. |
| `lib/widgets/journey_achievements_section.dart` | Reserved | Alternate standalone implementation of the achievements gallery kept for reference or modular reuse. |
| `lib/widgets/role_badges.dart` | Reserved | Standalone badge component kept for future user profile and skill tag expansions. |

---

## 6. Changelog

### [2026-11-30]
**Standardized Colors, Theme Button Styles, Theme-Adaptive Skills, and Unified Social Actions**
- **Core Theme (`lib/core/theme/app_theme.dart`):**
  - Added 7 semantic and brand constants: `actionBlue` (`#2563EB`), `deepDarkBackground` (`#090A0F`), `darkCardSurface` (`#0F111A`), `darkFormSurface` (`#131622`), `lightTextPrimary` (`#0F172A`), `statusGreen` (`#10B981`), `whatsappGreen` (`#25D366`).
  - Added global `elevatedButtonTheme` and `outlinedButtonTheme` in both `darkTheme` and `lightTheme` with `borderRadius: BorderRadius.circular(12)`, standardized 20x12 padding, elevation 4, and bold text.
- **Codebase Color Replacements:**
  - Replaced all occurrences of hardcoded hex values (`#2563EB`, `#090A0F`, `#0F111A`, `#131622`, `#0F172A`, `#10B981`, `#25D366`) with `AppTheme` constants across 22+ screen and widget files.
- **Skills Screen (`lib/screens/skills_section.dart`):**
  - Updated to fully adapt to system/selected theme mode (light & dark).
  - Replaced hardcoded black background gradient with `AppTheme.backgroundGradient` (dark) and light gradient (light).
  - Updated skill cards, tags, text, and containers to dynamically use `AppTheme.darkSurface` / `Colors.white` and `AppTheme.lightTextPrimary`.
- **Button Styles Cleanup:**
  - Removed redundant inline `style: ElevatedButton.styleFrom` and `style: OutlinedButton.styleFrom` shapes (radius 10/12), padding, and colors across `privacy_policy_screen.dart`, `terms_conditions_screen.dart`, `projects_section.dart`, `about_section.dart`, `pricing_section.dart`, `service_cta.dart`, `contact_primary_cta.dart`, and `contact_form_card.dart`.
- **Terms & Conditions Screen (`lib/screens/terms_conditions_screen.dart`):**
  - Replaced custom `_socialChip` implementation with standardized `UiHelper.socialButton` matching the rest of the application.
  - Removed duplicate `_socialChip` helper method.
- **Preserved Files Verified:**
  - Confirmed `footer_section.dart`, `journey_achievements_section.dart`, and `role_badges.dart` remain unmodified and intact.
- **Repository & Git:**
  - Updated `.gitignore` to explicitly exclude Python helper scripts (`*.py`) and `build/`.
- **Documentation:**
  - Generated `PROJECT_CONTEXT.md` to serve as the required single source of truth for all future tasks.

### [2026-11-30 - Architecture Refactoring Step 1]
**Architecture Analysis and Blueprint Proposal**
- **Git Branch:** Created and checked out new branch `architecture-refactor`.
- **Architecture Analysis:** Analyzed current `lib/` layout, identifying flat screen structure, 680-line monolithic `ui_helper.dart`, embedded data models, hardcoded URLs, and missing central route registry.
- **Proposal Created:** Formulated and saved full modular target architecture blueprint in `ARCHITECTURE.md` for user approval prior to file migrations.
- **Preserved Files Verified:** `footer_section.dart`, `journey_achievements_section.dart`, and `role_badges.dart` remain unmodified and in their original locations.

### [2026-11-30 - Architecture Refactoring Step 2]
**Modular Feature Folders, Core Services/Routes, and Data Sources Migration**
- **Core Additions (`lib/core/`):**
  - Added `AppConstants` (`lib/core/constants/app_constants.dart`) for WhatsApp, phone, email, and social URLs.
  - Added `AppStrings` (`lib/core/constants/app_strings.dart`) for app metadata, titles, and taglines.
  - Added `AppRoutes` (`lib/core/routes/app_routes.dart`) with centralized route names and slide transition builder.
  - Added `UrlLauncherService` (`lib/core/services/url_launcher_service.dart`) for unified URL, WhatsApp, email, and phone launching.
- **Data Layer Additions (`lib/data/`):**
  - Added clean data models: `ProjectModel`, `PricingPackageModel`, `SkillModel`, and `LegalClauseModel`.
  - Added static data sources: `ProjectsData`, `PricingData`, `SkillsData`, and `LegalData`.
  - *Note: In accordance with strict rules, screens retain their inline data until subsequent refactoring phases.*
- **Feature Folder Migration (`lib/features/`):**
  - Moved screens and widgets into dedicated feature packages:
    - `features/home/presentation/{screens, widgets}`
    - `features/about/presentation/screens`
    - `features/skills/presentation/screens`
    - `features/projects/presentation/screens`
    - `features/services/presentation/{screens, widgets}`
    - `features/pricing/presentation/screens`
    - `features/contact/presentation/{screens, widgets}`
    - `features/legal/presentation/{screens, widgets}`
- **Shared Folder Migration (`lib/shared/`):**
  - Moved global widgets to `shared/widgets/` (`responsive_navbar.dart`, `scroll_progress_indicator.dart`, `back_to_top_button.dart`).
  - Moved `ui_helper.dart` to `shared/helpers/ui_helper.dart`.
- **Preserved Files Verified:**
  - `footer_section.dart` remains in `lib/screens/`.
  - `journey_achievements_section.dart` and `role_badges.dart` remain in `lib/widgets/`.
- **Validation:**
  - Ran `flutter analyze` via Flutter SDK; verified 0 issues found. App builds and runs cleanly.

### [2026-11-30 - Home Screen Redesign]
**Option 1: Minimal & Editorial Redesign of Home Screen (`lib/features/home/`)**
- **Git Branch:** Created and pushed to `home-redesign`.
- **Typography & Font System:**
  - Added `google_fonts: ^6.2.1` to `pubspec.yaml`.
  - Configured `Space Grotesk` for headings and display titles, and `Inter` for body copy, text themes, and buttons in `lib/core/theme/app_theme.dart`.
  - Added reusable helper getters `AppTheme.headingStyle()` and `AppTheme.bodyStyle()`.
- **Hero Section Overhaul:**
  - Consolidated 6 gradient full-width buttons down to 2 purposeful actions:
    1. Primary CTA: `Explore Featured Work` (smooth scroll to featured project spotlight).
    2. Secondary CTA: `Discuss a Project` (direct slide navigation to Contact section).
  - Removed fuzzy neon blurred shadows around the avatar; implemented clean double-ring framed portrait with 2px `AppTheme.actionBlue` border.
  - Removed decorative emojis (`👋`, `🌟`, `🚀`, `💼`, `⚡`, `📩`, `🔐`, `📜`, `💡`, `🔥`, `🧠`, `💬`, `📈`, `🌐`, `⏳`) across all headings and buttons.
- **Color Discipline:**
  - Removed blue-purple background gradients; adopted `AppTheme.deepDarkBackground` (`#090A0F`) in dark mode and clean `#F8FAFC` in light mode.
  - Standardized on singular accent color: `AppTheme.actionBlue` (`#2563EB`) with `AppTheme.statusGreen` for status indicators.
- **Section Layout Diversification:**
  - Replaced repetitive `_sectionCard` containers with functional, asymmetric layouts.
  - Upgraded **SocialProX** to a dedicated **Featured Product Showcase** card featuring live status indicator, tech pills, and direct case study / source code buttons.
  - Replaced isolated mission/about cards with an editorial **About & Engineering Philosophy** section featuring 3 structured capability columns (Architecture, State Management, Backend & Cloud).
  - Modernized **Client Testimonial** card with quotation icon and refined typography.
- **Relocated Legal Links & Streamlined FABs:**
  - Moved `Privacy Policy` and `Terms & Conditions` from hero fold to footer.
  - Removed redundant red GitHub floating action button; unified floating actions to `BackToTopButton` and a single green WhatsApp chat FAB.
- **Drawer Menu Polish:**
  - Stripped all emojis from drawer menu items for a clean, professional aesthetic.
- **Child Widgets Updated:**
  - `animated_stat_counter.dart`: Replaced gradient text shader mask with solid `AppTheme.actionBlue` and Space Grotesk.
  - `animated_typing_role.dart`: Replaced gradient text mask and cyan dot with `AppTheme.actionBlue` and `AppTheme.statusGreen` active dot.
  - `career_timeline.dart`: Replaced gradient badge with solid `AppTheme.actionBlue` and Space Grotesk headings.
- **Verification:**
  - Passed `flutter analyze` with 0 issues.
  - Passed `flutter build web` in 40.6s.
  - Hot restarted Chrome web session (`task-523`) successfully.

### [2026-11-30 - Home Services & Pricing Card Enhancement]
**Dual Direct Action Buttons on Home Services Card**
- **Home Screen (`lib/features/home/presentation/screens/home_section.dart`):**
  - Updated `_buildServicesCard` to include two direct action buttons:
    1. Primary CTA (`ElevatedButton.icon`): `What I Can Build` -> navigates with custom slide transition to `ServicesScreen`.
    2. Secondary CTA (`OutlinedButton.icon`): `View Pricing & Packages` -> navigates with custom slide transition to `PricingSection`.
  - Implemented responsive layout via `LayoutBuilder`: buttons stack vertically on mobile screens (`< 480px`) and sit side-by-side on tablet/desktop.
  - Styled strictly in accordance with Option 1 Minimal & Editorial rules (using `AppTheme.actionBlue`, Space Grotesk / Inter typography, no emojis, no gradients).
- **Desktop Navbar Audit:**
  - Audited `ResponsiveNavbar`: confirmed that `NavigationSection` currently includes `home`, `about`, `skills`, `journey`, `projects`, `services`, `contact`, but does **not** have a direct `Pricing` link on the desktop navbar. Reported findings to user prior to any navbar edits.
- **Verification:**
  - Passed `flutter analyze` with 0 issues.
  - Passed `flutter build web` in 40.1s.
  - Hot-restarted Chrome session (`task-523`) in 905ms.

### [2026-11-30 - Home Header Modernization & Spacing Standardization]
**Modern Sticky Header & Unified Spacing across Home Section**
- **Modern Sticky Header (`lib/shared/widgets/responsive_navbar.dart`):**
  - Left: "Sagar Borkar" title in bold Space Grotesk (20px), clicking smoothly scrolls to top of Home.
  - Right: Theme mode toggle button AND 3-line hamburger menu button, **both always visible on mobile and desktop**.
  - Desktop Center: Clean nav links (`About`, `Projects`, `Services`, `Pricing`, `Contact`) with interactive hover animation: a subtle accent underline that smoothly slides in on hover (200ms).
  - Navigation sync: Added `pricing('Pricing')` to `NavigationSection` enum and wired `_pricingKey` on Home for direct smooth scrolling to Pricing card.
  - Zero-lag scroll architecture: Sticky at top (68px height) with solid background (`AppTheme.deepDarkBackground` / `#FFFFFF`, no `BackdropFilter`). Uses `ValueNotifier<bool>` to detect scroll threshold (> 8px) to toggle 1px bottom border without rebuilding the page. Wrapped in `RepaintBoundary`.
  - Entrance animation: Opacity and small slide-down entrance animation (350ms) on initial load; theme toggle button icon rotates & fades (200ms). All animation controllers properly disposed.
  - Mobile Drawer: 3-line hamburger button reliably opens drawer with all pages (`Pricing`, `Services`, `Skills`, `Privacy`, `Terms`).
- **Standardized Spacing System (`lib/core/theme/app_theme.dart` & `lib/features/home/presentation/screens/home_section.dart`):**
  - Added centralized spacing constants in `AppTheme`:
    - `spaceXs = 8.0`
    - `spaceSm = 12.0`
    - `spaceMd = 16.0`
    - `spaceCardMobile = 14.0`
    - `spaceCardDesktop = 20.0`
    - `spaceSection = 36.0`
  - Replaced arbitrary gap heights (48px, 56px, 40px, etc.) throughout `home_section.dart` with `AppTheme.spaceSection` (36px) between major sections, and `AppTheme.spaceCardDesktop` (20px) between adjacent cards.
  - Removed empty spacing artifacts.
- **Verification:**
  - Passed `flutter analyze` with 0 issues.
  - Passed `flutter build web`.

### [2026-12-01 - Remove 4 Photos & Gallery Cards]
**Asset & Gallery Cleanup (`lib/features/home/presentation/widgets/activity_gallery.dart` & `assets/images/`)**
- Deleted 4 requested images from `assets/images/` (and removed stale tracked copies from `build/web/assets/assets/images/`):
  - `assets/images/sagar_NSS_photo_2.webp`
  - `assets/images/sagar_persional_photo_8.webp`
  - `assets/images/sagar_persional_photo_9.webp`
  - `assets/images/sagar_persional_photo_10.webp`
- Removed their corresponding `ActivityMoment` cards (`drama_2`, `personal_7`, `personal_8`) from `ActivityGalleryWidget.moments` in `activity_gallery.dart`.
- **Verification:**
  - Passed `flutter analyze` with 0 issues.
  - Passed `flutter build web`.

### [2026-12-01 - Updated App Development Pricing & India/International Toggle]
**Balanced Solo Developer Pricing (`pricing_section.dart`, `pricing_data.dart`, `home_section.dart`)**
- **Market Toggle (`India (INR)` vs `International (USD)`):**
  - Added interactive currency/market switch on `PricingSection` (and synced inside the Cost Estimator) so each market sees its own realistic pricing without showing low INR equivalents to international clients.
- **Updated Packages & Screen Counts:**
  - **Basic App:** 3–4 Screens | `₹15,000 – ₹25,000` (India) / `$500 – $900` (International) | 5–10 Days (UI/offline, no backend/login)
  - **Standard App (Recommended):** 5–7 Screens (Auth + 3–4 Core Screens) | `₹35,000 – ₹60,000` (India) / `$1,200 – $2,200` (International) | 2–3 Weeks (Auth, Supabase/Firebase, REST API)
  - **Advanced App:** 8–12 Screens | `₹70,000 – ₹1,25,000+` (India) / `$2,500 – $4,500+` (International) | 3–6 Weeks
  - **Custom App:** 13+ Screens (Custom Quote)
- **Updated Add-Ons, Extra Screens & Payment Terms:**
  - Web Admin Panel: `₹25,000 – ₹60,000` (India) / `$900 – $2,000` (International)
  - Extra Screen rates split by complexity (`₹2,500 – ₹4,000` / `$80 – $150` static UI; `₹5,000 – ₹8,000` / `$180 – $300` dynamic API/DB). Payments, Real-Time Chat, Maps/Tracking & Video quoted separately.
  - Updated Payment Terms for UPI/NEFT (India) vs Skydo/Razorpay Export/Wise Business milestones (International).
- **Synced `HomeSection` & `PricingData`:**
  - Updated Home Pricing card summary to `Basic (3–4 Screens) • Standard (5–7) • Advanced (8–12) • Custom (13+)` and updated `PricingData.packages`.
- **Verification:**
  - Passed `flutter analyze` with 0 issues.
  - Passed `flutter build web`.

### [2026-12-01 - Projects Screen Update (MockTestProX Play Store, OfficialFarm, MusicProX)]
**Projects Catalog Update (`lib/features/projects/presentation/screens/projects_section.dart` & `lib/data/sources/projects_data.dart`)**
- **MockTestProX:** Updated status from `In Development` to `Published on Play Store` and added Google Play Store URL (`https://play.google.com/store/apps/details?id=com.mocktestprox.app&pcampaignid=web_share`), plus direct `View on Play Store` link on the compact card and details modal.
- **OfficialFarm:** Added new project entry (`In Development`, AgriTech / Farm Management).
- **MusicProX:** Added new project entry (`In Development`, Media & Music Streaming).
- **Empty Image Guard:** Handled empty `imagePath` cleanly with `Icons.apps_rounded` fallback in project cards and details modal.
- **App Icons Asset Folder (`assets/app_icons/` & `pubspec.yaml`):**
  - Created `assets/app_icons/` and added all 4 app icons (`socialprox_icon.webp`, `mocktestprox_icon.webp`, `officialfarm_icon.jpg`, `musicprox_icon.jpg`).
  - Registered `assets/app_icons/` in `pubspec.yaml` and wired all 4 projects in `projects_section.dart` and `projects_data.dart`.
- **Verification:**
  - Passed `flutter analyze` with 0 issues.

### [2026-12-01 - Home Hero Editorial Redesign & Performance Pass]
**Modular Hero Architecture (`lib/features/home/presentation/widgets/hero_section.dart`, `hero_dot_pattern.dart`, `hero_floating_chip.dart` & `home_section.dart`)**
- **Background & Parallax Typography:**
  - Added static dot-grid `CustomPainter` (`HeroDotPattern`, `shouldRepaint => false`) and 3 flowing sine-wave lines (`HeroWaveLines`, `CustomPainter` with `10s` `AnimationController` repaint listenable, `9px` path sampling, `AppTheme.actionBlue` / `primaryBlue` / muted neutral, paused on scroll >= `520px` and `MediaQuery.disableAnimations`), wrapped in `RepaintBoundary` & `IgnorePointer`.
  - Tightened Hero top gap (`24px` mobile / `28px` desktop below header by removing extra top `SizedBox` in `home_section.dart` and setting `stageHeight` to `176px`/`200px`).
  - Rendered giant `SAGAR BORKAR` Space Grotesk display typography behind the portrait in low-contrast `AppTheme` tint with `450ms` load fade+slide and scroll-driven parallax (`ValueNotifier<double>` + `ValueListenableBuilder`, zero whole-page `setState`).
- **Portrait & Floating Tech Icon Chips:**
  - Clean `1px`-bordered circular portrait frame (`136px` mobile / `160px` desktop, `ClipOval` + `BoxFit.cover`, `Alignment(0, 0.08)`, `precacheImage` + `cacheWidth`-only to preserve `1536×2048` 3:4 aspect ratio) and `400ms` scale (`0.96 -> 1.0`) + fade entrance.
  - Added all 6 thin-bordered Material icon chips on both desktop (`20px` icon) and mobile (`16px` icon, 3-left / 3-right ring) (`code`, `phone_android`, `storage_outlined`, `cloud_outlined`, `brush_outlined`, `rocket_launch_outlined`) with staggered entrance (`70ms` intervals), `150ms` desktop hover lift, and one shared `3.8s` floating `AnimationController` wrapped in `RepaintBoundary` that pauses automatically when scrolled past `520px` or when `MediaQuery.disableAnimations` is enabled.
- **Preserved CTAs & Navigation:**
  - Retained `RotatingRoleWidget`, subtitle, and both existing Hero CTAs (`Explore Featured Work`, `Discuss a Project`).
- **Verification:**
  - Passed `flutter analyze` with 0 issues.
  - Passed `flutter build web`.

### [2026-12-01 - Navigation Performance Fixes 1 & 2]
**Route-Aware Animation Pausing & Slide-Only Transitions (`app_routes.dart`, `app.dart`, `hero_section.dart`, `animated_typing_role.dart`, `ui_helper.dart`)**
- **Fix 1 — Pause Home Animations When Covered:**
  - Added `appRouteObserver` in `lib/core/routes/app_routes.dart` and wired `navigatorObservers: [appRouteObserver]` in `MyApp` (`lib/app.dart`).
  - Implemented `RouteAware` in `HomeHeroSection` and `RotatingRoleWidget` to pause `_floatController`, `_waveController`, and the `2.5s` `Timer.periodic` in `didPushNext()`, and resume in `didPopNext()`.
- **Fix 2 — Fast Slide-Only Route Transition:**
  - Updated `UiHelper.navigateWithSlideTransition` and `AppRoutes.buildSlideRoute` to set `opaque: true`, `maintainState: true`, `Curves.easeOutCubic`, `280 ms` forward / `240 ms` reverse, and slide-only (`SlideTransition` without full-page `FadeTransition`).
- **Verification:**
  - Passed `flutter analyze` with 0 issues.
  - Passed `flutter build web`.

### [2026-12-01 - Contact Screen Editorial Redesign & Performance Pass]
**Contact Screen (`lib/features/contact/presentation/screens/contact_section.dart` & `widgets/`)**
- **Structure & Responsive Flow:**
  - Replaced `SingleChildScrollView` + `Column` with `CustomScrollView` + `SliverPadding` + `SliverList`.
  - **Header (`ContactHero`):** Single availability pill (`Available for freelance and collaboration`), Space Grotesk `"Let's Work Together"`, Inter subtitle.
  - **Main Split:** Desktop (`>= 768 px`) shows divider-separated `ContactInfoCard` (Direct Contact + Social links) on the left and `ContactFormCard` on the right; Mobile (`< 768 px`) stacks `ContactFormCard` first, then `ContactInfoCard`.
  - **How It Works Strip (`ContactWorkflowCard`):** Card-free 5-step row on desktop / stacked list with thin `1px` dividers on mobile.
  - **Closing CTA (`ContactPrimaryCta`):** One closing line + solid `AppTheme.actionBlue` `"Start a Project"` button (plain-text WhatsApp).
- **Scoped Form State & Performance:**
  - Moved `_formKey`, `TextEditingController`s, and `_isSubmitting` inside `ContactFormCard` (disposed cleanly, zero whole-page `setState`).
  - Added single `300 ms` `ContactFadeSlide` entrance wrapper (`RepaintBoundary`), removed all emojis, gradients, neon glows, and heavy `BoxShadow`s.
  - Deleted 4 unused widget files: `contact_services_grid.dart`, `contact_featured_project_card.dart`, `contact_availability_card.dart`, `contact_action_bar.dart`.
- **Contact Screen Enhancements (Portrait, Icons, Client Info, FAQ, Micro-interactions):**
  - `ContactHero` (`lib/features/contact/presentation/widgets/contact_hero.dart`): Added circular portrait (`assets/images/sagar_borkar_Sg.webp`, `ClipOval`, `BoxFit.cover`, `Alignment(0, 0.08)`, `1px` `AppTheme.actionBlue` border, `96px` mobile / `120px` desktop, `cacheWidth`-only `2x`, `precacheImage`), `Icons.check_circle_outline` + `2s` pulsing `AppTheme.statusGreen` dot (`RepaintBoundary`, paused via `RouteAware` and `MediaQuery.disableAnimations`), two-line intro, tappable Play Store proof links (`SocialProX`, `MockTestProX`), and `See pricing` link.
  - `ContactInfoCard` (`lib/features/contact/presentation/widgets/contact_info_card.dart`): Added `36x36px` thin-bordered rounded square Material icon boxes, `Icons.arrow_outward` on tappable rows, `India • Mon to Sat, IST` location/hours line, and `150ms` `-2.5px` desktop hover lift.
  - `ContactWorkflowCard` (`lib/features/contact/presentation/widgets/contact_workflow_card.dart`): Added one Material icon per step.
  - `ContactFaqList` (`lib/features/contact/presentation/widgets/contact_faq_list.dart`): Added 4 collapsible `ExpansionTile` FAQs with thin dividers (no cards).
  - `ContactFormCard` & `ContactPrimaryCta`: Added `200ms` focus border transition (`_SmoothFocusField`) and `0.98` button press scale.
- **Verification:**
  - Passed `flutter analyze` with 0 issues.
  - Passed `flutter build web`.
