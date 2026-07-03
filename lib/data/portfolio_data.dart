class SkillCategory {
  const SkillCategory({required this.title, required this.skills});
  final String title;
  final List<String> skills;
}

class ExperienceItem {
  const ExperienceItem({
    required this.company,
    required this.role,
    required this.period,
    required this.achievements,
  });
  final String company;
  final String role;
  final String period;
  final List<String> achievements;
}

class ProjectItem {
  const ProjectItem({
    required this.title,
    required this.features,
    required this.technologies,
    required this.icon,
    required this.gradient,
  });
  final String title;
  final List<String> features;
  final List<String> technologies;
  final String icon;
  final List<int> gradient;
}

class EducationItem {
  const EducationItem({
    required this.institution,
    required this.degree,
    required this.location,
    required this.period,
  });
  final String institution;
  final String degree;
  final String location;
  final String period;
}

class AcademicProjectItem {
  const AcademicProjectItem({
    required this.title,
    required this.degree,
    required this.description,
    required this.technologies,
    required this.icon,
    required this.gradient,
  });
  final String title;
  final String degree;
  final String description;
  final List<String> technologies;
  final String icon;
  final List<int> gradient;
}

class TechLogo {
  const TechLogo({
    required this.name,
    this.icon,
    this.assetPath,
  });

  final String name;
  final String? icon;
  final String? assetPath;
}

const skillCategories = [
  SkillCategory(
    title: 'Programming',
    skills: ['Flutter', 'Dart', 'Python', 'Firebase', 'REST API'],
  ),
  SkillCategory(
    title: 'State Management',
    skills: ['Provider', 'Bloc', 'GetX'],
  ),
  SkillCategory(
    title: 'Backend',
    skills: [
      'Firebase',
      'Firestore',
      'Authentication',
      'Cloud Messaging',
      'Python',
    ],
  ),
  SkillCategory(
    title: 'Payments',
    skills: ['Razorpay', 'Stripe', 'PayPal'],
  ),
  SkillCategory(
    title: 'Tools',
    skills: [
      'Android Studio',
      'VS Code',
      'Git',
      'GitHub',
      'Figma',
      'Canva',
      'Xcode',
    ],
  ),
  SkillCategory(
    title: 'AI',
    skills: [
      'ML Kit',
      'Machine Learning',
      'OpenCV',
      'PyTorch',
      'Hugging Face',
      'NumPy',
    ],
  ),
];

const experiences = [
  ExperienceItem(
    company: 'Fablead Technolab',
    role: 'Flutter Developer',
    period: 'July 2025 – Present',
    achievements: [
      'Developed 3 production Flutter apps',
      'Integrated 15+ REST APIs',
      'Firebase Authentication, Firestore & FCM',
      'Google Maps & Razorpay integration',
      'Published on Google Play & Apple App Store',
      'Reduced crashes by 40%',
      'Reduced startup time by 35%',
      'Delivered 25+ features',
      'Created app store creatives',
    ],
  ),
  ExperienceItem(
    company: 'iCeipts Technology',
    role: 'Flutter Developer',
    period: 'June 2022 – December 2022',
    achievements: [
      'Developed 2 Flutter applications with 50+ screens',
      'Payment Gateway integration with 99% success rate',
      'Firebase Cloud Messaging implementation',
      'Reduced memory usage & improved startup speed',
      'WhatsApp Sharing & Image Optimization',
    ],
  ),
];

const projects = [
  ProjectItem(
    title: 'Food Delivery Application',
    features: [
      'Restaurant Listing',
      'Live Tracking',
      'Google Maps',
      'Razorpay',
      'Firebase',
      'Push Notifications',
      'Admin Dashboard',
    ],
    technologies: [
      'Flutter',
      'Firebase',
      'REST API',
      'Google Maps',
      'Razorpay',
    ],
    icon: '🍕',
    gradient: [0xFFFF6B35, 0xFFFF8E53],
  ),
  ProjectItem(
    title: 'Hospital Management System',
    features: [
      'Appointments',
      'Doctors',
      'Patients',
      'Prescriptions',
      'Notifications',
      'Medical Records',
    ],
    technologies: ['Flutter', 'Firebase', 'REST API'],
    icon: '🏥',
    gradient: [0xFF06B6D4, 0xFF3B82F6],
  ),
  ProjectItem(
    title: 'Face Detection Application',
    features: [
      'Attendance',
      'Identity Verification',
      'Liveness Detection',
      'Cloud Sync',
    ],
    technologies: ['Flutter', 'Google ML Kit', 'Firebase'],
    icon: '🤖',
    gradient: [0xFF8B5CF6, 0xFFEC4899],
  ),
];

const education = [
  EducationItem(
    institution: 'Essex University',
    degree: 'Master of Science in Data Science and Its Applications',
    location: 'Colchester, United Kingdom',
    period: '2023 – 2024',
  ),
  EducationItem(
    institution: 'Bangalore University',
    degree: 'Master of Computer Applications',
    location: 'Bangalore, India',
    period: '2018 – 2020',
  ),
  EducationItem(
    institution: 'Veer Narmad South Gujarat University',
    degree: 'Bachelor of Computer Applications',
    location: 'Surat, India',
    period: '2014 – 2017',
  ),
];

const academicProjects = [
  AcademicProjectItem(
    title: 'Blind Assistance Indoor Object Detection',
    degree: 'MSc. Data Science and Its Applications',
    description:
        'Blind assistance for indoor object detection using a YOLO (You Only Look Once) model leverages real-time object recognition to aid visually impaired users in navigating indoor environments. The system employs YOLO due to its fast and accurate detection capabilities, identifying common indoor objects like chairs, tables, and doors. Typically, it is trained on limited but focused image datasets relevant to indoor scenes, enhancing detection performance in specific settings. Its efficiency, however, depends heavily on the diversity and quality of the dataset used during training and fine-tuning.',
    technologies: [
      'YOLO',
      'Computer Vision',
      'Deep Learning',
      'Python',
      'Object Detection',
    ],
    icon: '👁️',
    gradient: [0xFF8B5CF6, 0xFF6366F1],
  ),
  AcademicProjectItem(
    title:
        'Employee Access Management System for Company Product Utilization with Authorization Workflow',
    degree: 'M.C.A.',
    description:
        'The project titled "Employee Access Management System for Company Product Utilization with Authorization Workflow" focuses on managing and streamlining employee requests to use specific company products. Built as an Android application, it allows employees to submit access requests for particular tools or resources. These requests are sent to authorized personnel or managers for review and approval. The system uses Firebase for real-time database management, authentication, and notification services. This ensures secure handling of user data and instant communication of request status. The project enhances transparency, control, and efficiency in product usage within the organization, ensuring proper authorization and resource management.',
    technologies: [
      'Android',
      'Firebase',
      'Authentication',
      'Firestore',
      'Cloud Messaging',
    ],
    icon: '🔐',
    gradient: [0xFF06B6D4, 0xFF10B981],
  ),
];

const techLogos = [
  TechLogo(name: 'Flutter', assetPath: 'assets/images/tech/flutter.png'),
  TechLogo(name: 'Firebase', assetPath: 'assets/images/tech/firebase.png'),
  TechLogo(name: 'Dart', assetPath: 'assets/images/tech/dart.png'),
  TechLogo(name: 'Git', assetPath: 'assets/images/tech/git.png'),
  TechLogo(name: 'GitHub', assetPath: 'assets/images/tech/github.png'),
  TechLogo(name: 'Python', assetPath: 'assets/images/tech/python.png'),
  TechLogo(name: 'Google Maps', icon: '🗺️'),
  TechLogo(name: 'Razorpay', icon: '💳'),
  TechLogo(name: 'Android', assetPath: 'assets/images/tech/android.png'),
  TechLogo(name: 'iOS', assetPath: 'assets/images/tech/ios.png'),
  TechLogo(name: 'Figma', assetPath: 'assets/images/tech/figma.png'),
  TechLogo(name: 'Canva', assetPath: 'assets/images/tech/canva.png'),
  TechLogo(name: 'ML Kit', icon: '🧠'),
];

const aboutSummary = '''
Flutter Developer with 1.5+ years of experience building Android & iOS applications. I specialize in crafting pixel-perfect, performant mobile experiences that scale from prototype to production.

My expertise spans the full mobile development lifecycle — from architecture and state management to Firebase backend integration, payment gateways, and App Store publishing. I'm passionate about writing clean, maintainable Dart code and delivering apps that users love.

Currently exploring Artificial Intelligence and Machine Learning for intelligent mobile applications, combining my Data Science background with mobile engineering to build the next generation of smart apps.
''';

const aboutExpertise = [
  'Flutter',
  'Dart',
  'Firebase',
  'REST APIs',
  'Google Maps',
  'Razorpay',
  'Push Notifications',
  'ML Kit',
  'App Store Publishing',
  'Performance Optimization',
];
