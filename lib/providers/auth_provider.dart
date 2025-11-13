import 'package:flutter/material.dart';
import 'package:wms_mobile/models/user.dart';
import 'package:wms_mobile/services/http_service.dart';
import 'package:wms_mobile/services/storage_service.dart';
import 'package:wms_mobile/constants/app_constants.dart';

/// Authentication state enum
enum AuthState {
  initial,
  loading,
  authenticated,
  unauthenticated,
  error,
}

/// Auth Provider for managing authentication state and operations
class AuthProvider extends ChangeNotifier {
  final HttpService _httpService = HttpService();
  final StorageService _storageService = StorageService();

  AuthState _state = AuthState.initial;
  User? _user;
  String? _errorMessage;
  String? _token;

  // Getters
  AuthState get state => _state;
  User? get user => _user;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _state == AuthState.authenticated;
  bool get isLoading => _state == AuthState.loading;

  /// Initialize auth provider by checking for saved token
  Future<void> initialize() async {
    try {
      final token = _storageService.getUser(AppConstants.spTokenKey);
      final userData = _storageService.getUser(AppConstants.spUserKey);

      if (token != null && userData != null) {
        _token = token;
        _user = User.fromJson(userData);
        _httpService.setAuthToken(token);
        _state = AuthState.authenticated;
        notifyListeners();
      } else {
        _state = AuthState.unauthenticated;
      }
    } catch (e) {
      _state = AuthState.unauthenticated;
      _errorMessage = 'Failed to initialize auth: $e';
    }
  }

  /// Login with username and password
  Future<bool> login(String username, String password) async {
    try {
      _state = AuthState.loading;
      _errorMessage = null;
      notifyListeners();

      // Call login API
      final response = await _httpService.post(
        '/authentication/Auth/Login',
        data: {
          'username': username,
          'password': password,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data;
        _token = data['token'];
        _user = User.fromJson(data['user']);

        // Save token and user data
        await _storageService.saveUser(AppConstants.spTokenKey, _token);
        await _storageService.saveUser(AppConstants.spUserKey, _user?.toJson());

        // Set auth header
        _httpService.setAuthToken(_token!);

        _state = AuthState.authenticated;
        notifyListeners();
        return true;
      } else {
        final data = response.data;
        _errorMessage = data['message'] ?? 'Login failed';
        _state = AuthState.error;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = 'Login error: $e';
      _state = AuthState.error;
      notifyListeners();
      return false;
    }
  }

  /// Logout
  Future<void> logout() async {
    try {
      // Call logout API if needed
      await _httpService.post('/auth/logout');
    } catch (e) {
      // Continue logout even if API call fails
    }

    _token = null;
    _user = null;
    _errorMessage = null;

    // Clear stored data
    await _storageService.clearUser(AppConstants.spTokenKey);
    await _storageService.clearUser(AppConstants.spUserKey);
    _httpService.clearAuthToken();

    _state = AuthState.unauthenticated;
    notifyListeners();
  }

  /// Refresh token
  Future<bool> refreshToken() async {
    try {
      final response = await _httpService.post('/auth/refresh');

      if (response.statusCode == 200) {
        _token = response.data['token'];
        await _storageService.saveUser(AppConstants.spTokenKey, _token);
        _httpService.setAuthToken(_token!);
        return true;
      }
      return false;
    } catch (e) {
      logout();
      return false;
    }
  }

  /// Update user profile
  Future<bool> updateProfile(User updatedUser) async {
    try {
      _state = AuthState.loading;
      notifyListeners();

      final response = await _httpService.put(
        '/user/profile',
        data: updatedUser.toJson(),
      );

      if (response.statusCode == 200) {
        _user = User.fromJson(response.data);
        await _storageService.saveUser(AppConstants.spUserKey, _user?.toJson());
        _state = AuthState.authenticated;
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      _errorMessage = 'Failed to update profile: $e';
      _state = AuthState.error;
      notifyListeners();
      return false;
    }
  }

  /// Clear error message
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
