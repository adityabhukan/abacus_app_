import '../../../core/constants/api_constant.dart';
import '../../../core/network/api_service.dart';

class ProfileRepository {
  final ApiService _api = ApiService();

  /// ----------------------------
  /// Get Logged In User Profile
  /// ----------------------------
  Future<Map<String, dynamic>> getProfile() async {
    return await _api.get(
      ApiConstants.getProfile,
      requiresAuth: true,
    );
  }

  /// ----------------------------
  /// Update Profile
  /// ----------------------------
  Future<Map<String, dynamic>> updateProfile(
    Map<String, dynamic> body,
  ) async {
    return await _api.put(
      ApiConstants.updateProfile,
      body,
      requiresAuth: true,
    );
  }

  /// ----------------------------
  /// Change Password
  /// ----------------------------
  Future<Map<String, dynamic>> changePassword(
    Map<String, dynamic> body,
  ) async {
    return await _api.put(
      ApiConstants.changePassword,
      body,
      requiresAuth: true,
    );
  }
}