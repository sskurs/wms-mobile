import 'package:wms_mobile/constants/app_constants.dart';
import 'package:wms_mobile/services/http_service.dart';

/// Quick API connection test
/// Run with: dart run test_api_connection.dart
/// (Requires Dart CLI tools installed)
Future<void> main() async {
  print('🔌 WMS Mobile - API Connection Test');
  print('=====================================\n');

  print('📝 Testing API Configuration:');
  print('Base URL: ${AppConstants.baseUrl}');
  print('Timeout: ${AppConstants.apiTimeout.inSeconds}s\n');

  final httpService = HttpService();

  // Test 1: Check if API is reachable
  print('✅ Test 1: Checking if API is reachable...');
  try {
    await httpService.get('/health').timeout(
      Duration(seconds: 5),
      onTimeout: () {
        throw Exception('Request timed out - API not responding');
      },
    );
    print('✓ API is reachable!\n');
  } catch (e) {
    print('✗ API not reachable: $e');
    print('  Make sure backend is running at ${AppConstants.baseUrl}\n');
  }

  // Test 2: Test login endpoint (will fail with invalid credentials, but shows endpoint exists)
  print('✅ Test 2: Testing login endpoint...');
  try {
    final response = await httpService.post(
      '/auth/login',
      data: {
        'email': 'test@test.com',
        'password': 'testpass',
      },
    ).timeout(
      Duration(seconds: 5),
      onTimeout: () {
        throw Exception('Login request timed out');
      },
    );
    print('✓ Login endpoint responds!');
    print('  Response status: ${response.statusCode}');
    print('  Response data: ${response.data}\n');
  } catch (e) {
    print('ℹ️  Login endpoint test: $e');
    print('  (This is expected if credentials are invalid)\n');
  }

  print('=====================================');
  print('✅ API Connection Test Complete!\n');
  print('📚 Next Steps:');
  print('  1. Test login in the app with valid credentials');
  print('  2. Check terminal/logcat for detailed request logs');
  print('  3. Verify token is saved after successful login');
  print('  4. Check that home screen loads with user data\n');
}
