import 'package:abacus_app11/core/storage/session_manager.dart';
import 'package:abacus_app11/features/data/models/profile_model.dart';
import 'package:abacus_app11/features/domain/repositories/profile_repository.dart';
import 'package:flutter/material.dart';

class ProfileViewModel extends ChangeNotifier {
  final ProfileRepository _repository = ProfileRepository();

  ProfileModel? _profile;

  ProfileModel? get profile => _profile;

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  String _errorMessage = "";

  String get errorMessage => _errorMessage;

  /// ----------------------------
  /// Get Logged In User Profile
  /// ----------------------------
  Future<bool> getProfile() async {
    // Guest users don't have a profile
    if (SessionManager.role.toLowerCase() == "guest") {
      _errorMessage = "Guest users don't have a profile.";
      notifyListeners();
      return false;
    }

    _isLoading = true;
    _errorMessage = "";
    notifyListeners();

    try {
      final response = await _repository.getProfile();

      if (response["success"] == true) {
        _profile = ProfileModel.fromJson(response["data"]);

        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _errorMessage = response["message"] ?? "Failed to load profile";

        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = e.toString();

      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// ----------------------------
  /// Refresh Profile
  /// ----------------------------
  Future<void> refreshProfile() async {
    await getProfile();
  }

  /// ----------------------------
/// Update Profile
/// ----------------------------
Future<bool> updateProfile({
  required String firstName,
  required String lastName,
  required String displayName,
}) async {
  _isLoading = true;
  notifyListeners();

  final response = await _repository.updateProfile({
    "firstName": firstName,
    "lastName": lastName,
    "displayName": displayName,
  });

  _isLoading = false;

  if (response["success"] == true) {
    await getProfile();
    return true;
  } else {
    _errorMessage = response["message"] ?? "Profile update failed";
    notifyListeners();
    return false;
  }
}

/// ----------------------------
/// Change Password
/// ----------------------------
Future<bool> changePassword({
  required String currentPassword,
  required String newPassword,
}) async {
  _isLoading = true;
  _errorMessage = "";
  notifyListeners();

  try {
    final response = await _repository.changePassword({
      "currentPassword": currentPassword,
      "newPassword": newPassword,
    });

    _isLoading = false;

    if (response["success"] == true) {
      notifyListeners();
      return true;
    } else {
      _errorMessage =
          response["message"] ?? "Unable to change password";
      notifyListeners();
      return false;
    }
  } catch (e) {
    _isLoading = false;
    _errorMessage = e.toString();
    notifyListeners();
    return false;
  }
}
  /// ----------------------------
  /// Clear Profile
  /// ----------------------------
  void clearProfile() {
    _profile = null;
    _errorMessage = "";
    notifyListeners();
  }
}