import '../models/project_model.dart';

class ProjectsData {
  static const List<ProjectModel> projects = [
    ProjectModel(
      id: 'socialprox',
      title: 'SocialProX',
      subtitle: 'Cross-platform Social Media Application',
      description:
          'A real-world cross-platform social media application with real-time chat, posts, media sharing, and instant feed updates.',
      imagePath: 'assets/images/premium_futuristic_S_transparent.webp',
      technologies: ['Flutter', 'Dart', 'Supabase', 'Cloudinary', 'REST APIs'],
      features: [
        '💬 Real-time Chat & Direct Messaging',
        '📰 Social Feed & Media Posts',
        '👤 User Profiles & Authentication',
        '⚡ Supabase Backend & Database',
      ],
      status: '📱 Published on Play Store',
      category: 'Social Media / Networking',
      projectUrl:
          'https://play.google.com/store/apps/details?id=com.socialprox.app',
      isFeatured: true,
    ),
    ProjectModel(
      id: 'mocktestprox',
      title: 'MockTestProX',
      subtitle: 'Competitive Exam Prep & Mock Test App',
      description:
          'A competitive exam preparation and mock-test application built for exams such as NEET, JEE, SSC, UPSC, Banking, and Railway with practice tests & analytics.',
      imagePath: 'assets/images/MockTestProx_.webp',
      technologies: ['Flutter', 'Dart', 'Riverpod', 'Supabase'],
      features: [
        '📝 Practice Tests & Mock Exams (NEET, JEE, SSC, UPSC, Banking, Railway)',
        '📊 Exam-Focused Analytics & Performance Tracking',
        '⚡ Riverpod State Management & Supabase Integration',
      ],
      status: '🚧 In Development',
      category: 'Education / Exam Preparation',
      isFeatured: false,
    ),
    ProjectModel(
      id: 'portfolio',
      title: 'Sagar Borkar Portfolio',
      subtitle: 'Developer & Product Showcase Portfolio',
      description:
          'Personal cross-platform developer portfolio showcasing real-world software products, technical skills, and interactive photo gallery.',
      imagePath: 'assets/images/sagar_borkar_Sg.webp',
      technologies: ['Flutter', 'Dart', 'Material 3', 'Riverpod'],
      features: [
        '🎨 Responsive Material 3 Design',
        '📸 Interactive Life & Achievements Lightbox',
        '🌓 Dark & Light Theme Modes',
        '⚡ Fast & Smooth 60 FPS Performance',
      ],
      status: '🟢 Live Portfolio',
      category: 'Developer Portfolio',
      sourceUrl: 'https://github.com/sagarborkar0888-wq',
      isFeatured: false,
    ),
  ];
}
