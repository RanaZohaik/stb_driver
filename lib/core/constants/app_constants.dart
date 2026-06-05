class AppConstants {
  // Base URLs
  static const String baseUrl = 'https://api.stbrider.se/api/v1'; // Update to the correct backend URL
  static const String socketUrl = 'https://api.stbrider.se'; // Update to correct websocket URL
  
  // Storage keys
  static const String tokenKey = 'auth_token';
  static const String userIdKey = 'user_id';
  static const String driverStatusKey = 'driver_status';
  
  // Default values
  static const int socketReconnectAttempts = 5;
  static const Duration locationUpdateInterval = Duration(seconds: 5);
}
