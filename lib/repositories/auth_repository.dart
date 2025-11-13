import 'package:wms_mobile/models/user.dart';
import 'package:wms_mobile/models/api_response.dart';
import 'package:wms_mobile/services/http_service.dart';

/// Auth Repository for handling authentication API calls
class AuthRepository {
  final HttpService _httpService = HttpService();

  /// Login user
  Future<ApiResponse<Map<String, dynamic>>> login({
    required String username,
    required String password,
  }) async {
    try {
      final response = await _httpService.post(
        '/authentication/Auth/Login',
        data: {
          'username': username,
          'password': password,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return ApiResponse.success(
          data: response.data,
          message: 'Login successful',
          statusCode: response.statusCode,
        );
      } else {
        return ApiResponse.error(
          message: response.data['message'] ?? 'Login failed',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      return ApiResponse.error(
        message: 'Login error: $e',
      );
    }
  }

  /// Register new user
  Future<ApiResponse<Map<String, dynamic>>> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await _httpService.post(
        '/auth/register',
        data: {
          'name': name,
          'email': email,
          'password': password,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return ApiResponse.success(
          data: response.data,
          message: 'Registration successful',
          statusCode: response.statusCode,
        );
      } else {
        return ApiResponse.error(
          message: response.data['message'] ?? 'Registration failed',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      return ApiResponse.error(
        message: 'Registration error: $e',
      );
    }
  }

  /// Logout
  Future<ApiResponse<void>> logout() async {
    try {
      final response = await _httpService.post('/auth/logout');

      if (response.statusCode == 200) {
        return ApiResponse.success(
          data: null,
          message: 'Logout successful',
        );
      } else {
        return ApiResponse.error(
          message: 'Logout failed',
        );
      }
    } catch (e) {
      // Return success even if logout fails on API side
      return ApiResponse.success(
        data: null,
        message: 'Logged out',
      );
    }
  }

  /// Refresh token
  Future<ApiResponse<String>> refreshToken() async {
    try {
      final response = await _httpService.post('/auth/refresh');

      if (response.statusCode == 200) {
        final token = response.data['token'];
        return ApiResponse.success(
          data: token,
          message: 'Token refreshed',
        );
      } else {
        return ApiResponse.error(
          message: 'Token refresh failed',
        );
      }
    } catch (e) {
      return ApiResponse.error(
        message: 'Token refresh error: $e',
      );
    }
  }

  /// Get user profile
  Future<ApiResponse<User>> getProfile() async {
    try {
      final response = await _httpService.get('/user/profile');

      if (response.statusCode == 200) {
        final user = User.fromJson(response.data);
        return ApiResponse.success(
          data: user,
          message: 'Profile fetched',
        );
      } else {
        return ApiResponse.error(
          message: 'Failed to fetch profile',
        );
      }
    } catch (e) {
      return ApiResponse.error(
        message: 'Profile fetch error: $e',
      );
    }
  }

  /// Update user profile
  Future<ApiResponse<User>> updateProfile(User user) async {
    try {
      final response = await _httpService.put(
        '/user/profile',
        data: user.toJson(),
      );

      if (response.statusCode == 200) {
        final updatedUser = User.fromJson(response.data);
        return ApiResponse.success(
          data: updatedUser,
          message: 'Profile updated',
        );
      } else {
        return ApiResponse.error(
          message: 'Failed to update profile',
        );
      }
    } catch (e) {
      return ApiResponse.error(
        message: 'Profile update error: $e',
      );
    }
  }
}
