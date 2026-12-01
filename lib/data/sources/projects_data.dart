import '../models/project_model.dart';

class ProjectsData {
  static const List<ProjectModel> projects = [
    ProjectModel(
      id: 'socialprox',
      title: 'SocialProX',
      subtitle: 'Cross-platform Social Media Application',
      description:
          'A real-world cross-platform social media application with real-time chat, posts, media sharing, and instant feed updates.',
      imagePath: 'assets/app_icons/socialprox_icon.webp',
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
      imagePath: 'assets/app_icons/mocktestprox_icon.webp',
      technologies: ['Flutter', 'Dart', 'Riverpod', 'Supabase'],
      features: [
        '📝 Practice Tests & Mock Exams (NEET, JEE, SSC, UPSC, Banking, Railway)',
        '📊 Exam-Focused Analytics & Performance Tracking',
        '⚡ Riverpod State Management & Supabase Integration',
      ],
      status: '📱 Published on Play Store',
      category: 'Education / Exam Preparation',
      projectUrl:
          'https://play.google.com/store/apps/details?id=com.mocktestprox.app&pcampaignid=web_share',
      isFeatured: false,
    ),
    ProjectModel(
      id: 'officialfarm',
      title: 'OfficialFarm',
      subtitle: 'Smart Agriculture & Farm Management App',
      description:
          'A modern agriculture and farm operations application built with Flutter to help farmers and agri-businesses track crops, resources, and daily farm workflows.',
      imagePath: 'assets/app_icons/officialfarm_icon.jpg',
      technologies: ['Flutter', 'Dart', 'Riverpod', 'Supabase'],
      features: [
        'Crop & Farm Activity Tracking',
        'Resource & Inventory Management',
        'Offline-First Mobile Experience',
      ],
      status: '🚧 In Development',
      category: 'AgriTech / Farm Management',
      isFeatured: false,
    ),
    ProjectModel(
      id: 'musicprox',
      title: 'MusicProX',
      subtitle: 'Cross-Platform Music Streaming & Player App',
      description:
          'A sleek Flutter music streaming and audio player application featuring curated playlists, background audio playback, and smooth media controls.',
      imagePath: 'assets/app_icons/musicprox_icon.jpg',
      technologies: ['Flutter', 'Dart', 'Riverpod', 'REST APIs'],
      features: [
        'Background Audio Playback & Queue Control',
        'Curated Playlists & Track Discovery',
        'Responsive Material 3 Player UI',
      ],
      status: '🚧 In Development',
      category: 'Media & Music Streaming',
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
