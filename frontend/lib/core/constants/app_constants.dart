class AppConstants {
  // API Base URLs
  static const String apiBaseUrl = 'http://localhost:8000'; // Development
  // static const String apiBaseUrl = 'https://api.cradlely.com'; // Production
  
  // Local Storage Keys
  static const String tokenKey = 'auth_token';
  static const String userDataKey = 'user_data';
  static const String appSettingsKey = 'app_settings';
  
  // Feature Flags
  static const bool enableAnalytics = false;
  static const bool enablePushNotifications = true;
  
  // App Settings Defaults
  static const bool defaultDarkMode = false;
  static const String defaultLanguage = 'en';
  static const bool defaultNotificationsEnabled = true;
  
  // App Info
  static const String appName = 'Cradlely';
  static const String appVersion = '1.0.0';
  
  // Storage
  static const String onboardingBoxName = 'onboarding_box';
  static const String recoveryPlanBoxName = 'recovery_plan_box';
  static const String activitiesBoxName = 'activities_box';
  static const String checkInsBoxName = 'check_ins_box';
  static const String contentBoxName = 'content_box';
  
  // Assets
  static const String assetsImagesPath = 'assets/images/';
  static const String assetsIconsPath = 'assets/icons/';
  
  // Onboarding
  static const int minAge = 18;
  static const int maxAge = 60;
  static const int minSleepHours = 0;
  static const int maxSleepHours = 24;
  
  // Recovery Tracking
  static const int targetHydrationGlasses = 8;
  static const int defaultHydrationGlasses = 0;
  
  // Date Formats
  static const String dateFormatFull = 'MMMM d, yyyy';
  static const String dateFormatShort = 'MM/dd/yyyy';
  static const String timeFormat = 'h:mm a';
} 