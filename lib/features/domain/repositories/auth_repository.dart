import '../../../core/constants/api_constant.dart';
import '../../../core/network/api_service.dart';

class AuthRepository {
  final ApiService _api = ApiService();

  /// -------------------------------
  /// Login
  /// -------------------------------
  Future<Map<String, dynamic>> login(
    Map<String, dynamic> body,
  ) async {
    return await _api.post(
      ApiConstants.login,
      body,
      requiresAuth: false,
    );
  }

  /// -------------------------------
  /// Register
  /// -------------------------------
  Future<Map<String, dynamic>> register(
    Map<String, dynamic> body,
  ) async {
    return await _api.post(
      ApiConstants.register,
      body,
      requiresAuth: false,
    );
  }

  /// -------------------------------
  /// Guest Login
  /// -------------------------------
  Future<Map<String, dynamic>> guestLogin() async {
    return await _api.guestLogin();
  }

  /// -------------------------------
  /// Refresh Token
  /// -------------------------------
  Future<Map<String, dynamic>> refreshToken(
    Map<String, dynamic> body,
  ) async {
    return await _api.post(
      ApiConstants.refresh,
      body,
      requiresAuth: false,
    );
  }

  /// -------------------------------
  /// Logout
  /// -------------------------------
  Future<Map<String, dynamic>> logout(
    Map<String, dynamic> body,
  ) async {
    return await _api.post(
      ApiConstants.logout,
      body,
      requiresAuth: true,
    );
  }
}