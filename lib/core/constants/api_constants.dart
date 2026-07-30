import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConstants {
  ApiConstants._();

  static String get baseUrl =>
      dotenv.isInitialized ? (dotenv.env['API_BASE_URL'] ?? '') : '';

  // Timeout
  static const int connectTimeout = 15000;
  static const int receiveTimeout = 15000;

  static String get mapTileUrl => dotenv.isInitialized
      ? (dotenv.env['MAP_TILE_SERVER_URL'] ??
            'https://tile.openstreetmap.org/{z}/{x}/{y}.png')
      : 'https://tile.openstreetmap.org/{z}/{x}/{y}.png';

  static String get mapUserAgent => dotenv.isInitialized
      ? (dotenv.env['MAP_USER_AGENT'] ?? 'com.fadilsflow.mybagwh')
      : 'com.fadilsflow.mybagwh';

  static String get firebaseProjectId =>
      dotenv.isInitialized ? (dotenv.env['FIREBASE_PROJECT_ID'] ?? '') : '';

  // Product endpoints
  static const String products = '/products';
  static String productDetail(String id) => '/products/$id';

  // Order endpoints
  static const String orders = '/orders';
  static String orderDetail(String id) => '/orders/$id';
  static String updateOrderStatus(String id) => '/orders/$id/status';

  // Auth endpoints
  static const String login = '/auth/login';
  static const String register = '/auth/register';
}
