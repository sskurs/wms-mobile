/// Application constants
class AppConstants {
  // API Configuration
  static const String baseUrl = 'https://dev.wmsapi.propixtech.in/api';
  static const Duration apiTimeout = Duration(seconds: 30);
  
  // App Metadata
  static const String appName = 'WMS Mobile';
  static const String appVersion = '1.0.0';
  
  // Shared Preferences Keys
  static const String spTokenKey = 'auth_token';
  static const String spUserKey = 'user_data';
  static const String spRefreshTokenKey = 'refresh_token';
  
  // Hive Box Names
  static const String userBoxName = 'users';
  static const String inventoryBoxName = 'inventory';
  static const String ordersBoxName = 'orders';
  static const String cacheBoxName = 'cache';
}
