import 'package:abacus_app11/core/storage/local_storage.dart';
import 'package:abacus_app11/core/storage/session_manager.dart';
import 'package:abacus_app11/features/domain/repositories/auth_repository.dart';
import 'package:flutter/material.dart';

class LoginViewModel extends ChangeNotifier {
  final AuthRepository repository = AuthRepository();

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
    String? instituteId,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      final body = <String, dynamic>{
        "email": email.trim(),
        "password": password.trim(),
      };

      if (instituteId != null && instituteId.trim().isNotEmpty) {
        body["instituteId"] = instituteId.trim();
      }

      final response = await repository.login(body);

      return response;
    } catch (e) {
      return {
        "success": false,
        "message": e.toString(),
      };
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<Map<String, dynamic>> guestLogin() async {
  _isLoading = true;
  notifyListeners();

  try {
    final response = await repository.guestLogin();

    if (response["success"] == true) {
      final data = response["data"] ?? {};

      // Store guest session
      SessionManager.accessToken = data["accessToken"] ?? "";
      SessionManager.refreshToken = "";
      SessionManager.role = "GUEST";
      SessionManager.email = "";
      SessionManager.userId = "";
      SessionManager.institutionId = "";
    }

    return response;
  } catch (e) {
    return {
      "success": false,
      "message": e.toString(),
    };
  } finally {
    _isLoading = false;
    notifyListeners();
  }
}

Future<Map<String, dynamic>> logout() async {
  _isLoading = true;
  notifyListeners();

  try {
    final response = await repository.logout({
      "refreshToken": SessionManager.refreshToken,
    });

    // Clear local session regardless of API response
    await LocalStorage.clear();

    SessionManager.accessToken = "";
    SessionManager.refreshToken = "";
    SessionManager.role = "";
    SessionManager.email = "";
    SessionManager.userId = "";
    SessionManager.institutionId = "";

    return {
      "success": true,
      "message": "Logout Successful",
    };
  } catch (e) {
    // Even if API fails, clear local session
    await LocalStorage.clear();

    SessionManager.accessToken = "";
    SessionManager.refreshToken = "";
    SessionManager.role = "";
    SessionManager.email = "";
    SessionManager.userId = "";
    SessionManager.institutionId = "";

    return {
      "success": true,
      "message": "Logout Successful",
    };
  } finally {
    _isLoading = false;
    notifyListeners();
  }
}
}