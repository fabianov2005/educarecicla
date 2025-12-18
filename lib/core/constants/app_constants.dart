class AppConstants {
  // API
  static const String baseUrl = 'https://api.educarecicla.com';
  static const int connectionTimeout = 30000;
  static const int receiveTimeout = 30000;
  
  // Storage Keys
  static const String userTokenKey = 'user_token';
  static const String userIdKey = 'user_id';
  static const String userLocationKey = 'user_location';
  
  // Image Recognition
  static const double minConfidenceThreshold = 0.9;
  static const int maxImageSize = 2048;
}

