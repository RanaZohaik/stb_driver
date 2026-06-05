class ApiEndpoints {
  ApiEndpoints._();

  // Authentication
  static const String login = '/api/v1/driver/login';
  static const String verifyOtp = '/api/v1/driver/verify-otp';
  static const String logout = '/api/v1/driver/logout';

  // Profile & Duty
  static const String profile = '/api/v1/driver/profile';
  static const String updateStatus = '/api/v1/driver/status'; // To toggle online/offline
  static const String updateLocation = '/api/v1/driver/location'; // To update coordinates

  // Rides
  static const String activeRide = '/api/v1/driver/ride/active';
  static const String acceptRide = '/api/v1/driver/ride/accept';
  static const String rejectRide = '/api/v1/driver/ride/reject';
  static const String updateRideStatus = '/api/v1/driver/ride/status';

  // Earnings
  static const String earningsSummary = '/api/v1/driver/earnings/summary';
  static const String requestPayout = '/api/v1/driver/earnings/payout';
}
