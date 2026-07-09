// import 'package:shared_preferences/shared_preferences.dart';

// class SharedPref {
//   static late SharedPreferences prefs;

//   static Future init() async {
//     prefs = await SharedPreferences.getInstance();
//   }

//   // Save Login

//   static Future saveLogin({
//     required String token,
//     required String refreshToken,
//     required String role,
//     required String email,
//     required String userId,
//   }) async {
//     await prefs.setString("token", token);
//     await prefs.setString("refreshToken", refreshToken);
//     await prefs.setString("role", role);
//     await prefs.setString("email", email);
//     await prefs.setString("userId", userId);
//   }

//   // Getters

//   static String get token => prefs.getString("token") ?? "";

//   static String get refreshToken =>
//       prefs.getString("refreshToken") ?? "";

//   static String get role =>
//       prefs.getString("role") ?? "";

//   static String get email =>
//       prefs.getString("email") ?? "";

//   static String get userId =>
//       prefs.getString("userId") ?? "";

//   static bool get isLoggedIn =>
//       token.isNotEmpty;

//   // Logout

//   static Future logout() async {
//     await prefs.clear();
//   }
// }