class AppConstants {
  // App Information
  static const String appName = 'Ashwin Jauhary Portfolio';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'Modern Flutter Portfolio App';
  
  // Animation Durations
  static const Duration fastAnimation = Duration(milliseconds: 200);
  static const Duration normalAnimation = Duration(milliseconds: 300);
  static const Duration slowAnimation = Duration(milliseconds: 500);
  static const Duration verySlowAnimation = Duration(milliseconds: 800);
  
  // Animation Delays
  static const Duration immediateDelay = Duration.zero;
  static const Duration shortDelay = Duration(milliseconds: 100);
  static const Duration mediumDelay = Duration(milliseconds: 200);
  static const Duration longDelay = Duration(milliseconds: 400);
  
  // Spacing
  static const double spacingXS = 4.0;
  static const double spacingSM = 8.0;
  static const double spacingMD = 16.0;
  static const double spacingLG = 24.0;
  static const double spacingXL = 32.0;
  static const double spacingXXL = 48.0;
  static const double spacingXXXL = 64.0;
  
  // Border Radius
  static const double radiusXS = 4.0;
  static const double radiusSM = 8.0;
  static const double radiusMD = 12.0;
  static const double radiusLG = 16.0;
  static const double radiusXL = 20.0;
  static const double radiusXXL = 24.0;
  static const double radiusXXXL = 32.0;
  
  // Screen Padding
  static const double screenPadding = 40.0;
  static const double cardPadding = 32.0;
  static const double sectionPadding = 60.0;
  
  // Image Sizes
  static const double profileImageSize = 150.0;
  static const double projectImageHeight = 200.0;
  static const double certificateImageHeight = 200.0;
  static const double qrCodeSize = 200.0;
  
  // Grid Settings
  static const int gridCrossAxisCount = 2;
  static const double gridCrossAxisSpacing = 20.0;
  static const double gridMainAxisSpacing = 20.0;
  static const double gridChildAspectRatio = 1.5;
  
  // Carousel Settings
  static const double carouselViewportFraction = 0.8;
  static const double carouselHeight = 400.0;
  static const Duration carouselAnimationDuration = Duration(milliseconds: 300);
  
  // Form Settings
  static const double formFieldHeight = 56.0;
  static const double formSpacing = 16.0;
  static const int maxMessageLength = 500;
  
  // URLs
  static const String githubUrl = 'https://github.com/ashwinjauhary';
  static const String linkedinUrl = 'https://linkedin.com/in/ashwinjauhary';
  static const String emailUrl = 'mailto:ashwin@example.com';
  static const String phoneUrl = 'tel:+919876543210';
  
  // Error Messages
  static const String networkError = 'Network error. Please check your connection.';
  static const String dataError = 'Error loading data. Please try again.';
  static const String formError = 'Please fill in all required fields.';
  static const String emailError = 'Please enter a valid email address.';
  static const String successMessage = 'Message sent successfully!';
  
  // Loading Messages
  static const String loadingData = 'Loading data...';
  static const String sendingMessage = 'Sending message...';
  static const String processing = 'Processing...';
  
  // Empty States
  static const String noProjects = 'No projects available';
  static const String noCertificates = 'No certificates available';
  static const String noSkills = 'No skills found in this category';
  
  // Accessibility
  static const String skipContent = 'Skip to content';
  static const String toggleTheme = 'Toggle theme';
  static const String openMenu = 'Open menu';
  static const String closeMenu = 'Close menu';
  static const String goBack = 'Go back';
  static const String viewDetails = 'View details';
  static const String contactMe = 'Contact me';
  
  // Social Media
  static const Map<String, String> socialUrls = {
    'github': 'https://github.com/ashwinjauhary',
    'linkedin': 'https://linkedin.com/in/ashwinjauhary',
    'twitter': 'https://twitter.com/ashwinjauhary',
    'instagram': 'https://instagram.com/ashwinjauhary',
    'facebook': 'https://facebook.com/ashwinjauhary',
  };
  
  // Skill Categories
  static const List<String> skillCategories = [
    'Frontend',
    'Backend', 
    'Languages',
    'Tools',
    'Soft Skills',
  ];
  
  // Project Status
  static const List<String> projectStatuses = [
    'Completed',
    'In Progress',
    'Planned',
  ];
  
  // Animation Curves
  static const List<String> animationCurves = [
    'easeIn',
    'easeOut',
    'easeInOut',
    'fastOutSlowIn',
    'bounceIn',
    'bounceOut',
    'elasticOut',
  ];
  
  // Breakpoints
  static const double mobileBreakpoint = 600.0;
  static const double tabletBreakpoint = 1024.0;
  static const double desktopBreakpoint = 1440.0;
  
  // Performance
  static const int maxCacheSize = 100;
  static const Duration cacheTimeout = Duration(hours: 1);
  static const int maxRetryAttempts = 3;
  
  // Debug
  static const bool enableDebugLogs = false;
  static const bool enablePerformanceOverlay = false;
  static const bool enableDebugBanner = false;
}
