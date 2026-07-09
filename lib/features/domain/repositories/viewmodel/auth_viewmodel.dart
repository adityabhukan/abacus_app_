// import 'package:abacus_app11/features/domain/repositories/auth_repository.dart';
// import 'package:flutter/material.dart';

// import '../../../../core/storage/local_storage.dart';
// import '../../../../core/storage/session_manager.dart';

// class AuthViewModel extends ChangeNotifier {
//   final AuthRepository _repository = AuthRepository();

//   bool isLoading = false;

//   Future<Map<String, dynamic>> login({
//     required String email,
//     required String password,
//     String? instituteId,
//   }) async {
//     isLoading = true;
//     notifyListeners();

//     final response = await _repository.login(
//       email: email,
//       password: password,
//       instituteId: instituteId,
//     );

//     if (response["success"] == true) {
//       final data = response["data"];

//       SessionManager.accessToken = data["accessToken"] ?? "";
//       SessionManager.refreshToken = data["refreshToken"] ?? "";

//       await LocalStorage.saveToken(SessionManager.accessToken);
//       await LocalStorage.saveRefreshToken(SessionManager.refreshToken);
//     }

//     isLoading = false;
//     notifyListeners();

//     return response;
//   }

//   Future<Map<String, dynamic>> register({
//     required String email,
//     required String password,
//     required String firstName,
//     required String lastName,
//     required String instituteId,
//   }) async {
//     isLoading = true;
//     notifyListeners();

//     final response = await _repository.register(
//       email: email,
//       password: password,
//       firstName: firstName,
//       lastName: lastName,
//       instituteId: instituteId,
//     );

//     isLoading = false;
//     notifyListeners();

//     return response;
//   }

//   Future<Map<String, dynamic>> guestLogin() async {
//     isLoading = true;
//     notifyListeners();

//     final response = await _repository.guestLogin();

//     isLoading = false;
//     notifyListeners();

//     return response;
//   }

//   Future<Map<String, dynamic>> refresh() async {
//     final token = await LocalStorage.getRefreshToken();

//     if (token == null) {
//       return {
//         "success": false,
//         "message": "No refresh token",
//       };
//     }

//     return await _repository.refreshToken(
//       refreshToken: token,
//     );
//   }

//   Future<Map<String, dynamic>> logout() async {
//     final token = await LocalStorage.getRefreshToken() ?? "";

//     final response = await _repository.logout(
//       refreshToken: token,
//     );

//     SessionManager.accessToken = "";
//     SessionManager.refreshToken = "";

//     await LocalStorage.clear();

//     return response;
//   }
// }