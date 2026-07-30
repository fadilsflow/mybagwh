class AppConstants {
  AppConstants._();

  static const String appName = 'MyBagWH';
  static const int connectionTimeout = 15000;
  static const int receiveTimeout = 15000;
  static const int cacheDuration = 3600;

  // SharedPreferences keys
  static const String keyIsFirstLaunch = 'is_first_launch';
  static const String keyLastSync = 'last_sync_time';

  // Secure storage keys
  static const String keyAuthToken = 'auth_token';
  static const String keyAdminEmail = 'admin_email';

  // Order status
  static const String statusBaru = 'Baru';
  static const String statusDiproses = 'Diproses';
  static const String statusSelesai = 'Selesai';

  // Bag categories
  static const String categoryTote = 'Tote';
  static const String categoryHandbag = 'Handbag';
  static const String categoryCrossbody = 'Crossbody';
  static const String categoryBackpack = 'Backpack';
  static const String categoryShoulderBag = 'Shoulder Bag';
  static const String categoryTravel = 'Travel';
  static const List<String> categories = [
    categoryTote,
    categoryHandbag,
    categoryCrossbody,
    categoryBackpack,
    categoryShoulderBag,
    categoryTravel,
  ];
}
