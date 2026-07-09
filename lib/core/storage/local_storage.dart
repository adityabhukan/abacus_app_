import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static const _token = "token";
  static const _refreshToken = "refreshToken";
  static const _role = "role";
  static const _email = "email";
  static const _userId = "userId";
  static const _institutionId = "institutionId";
  static const String _isGuestKey = "is_guest";

  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_token, token);
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_token);
  }

  static Future<void> saveRefreshToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_refreshToken, token);
  }

  static Future<String?> getRefreshToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_refreshToken);
  }

  static Future<void> saveRole(String role) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_role, role);
  }

  static Future<String?> getRole() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_role);
  }

  static Future<void> saveEmail(String email) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_email, email);
  }

  static Future<String?> getEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_email);
  }

  static Future<void> saveUserId(String id) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userId, id);
  }

  static Future<String?> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_userId);
  }

  static Future<void> saveInstitutionId(String id) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_institutionId, id);
  }

  static Future<String?> getInstitutionId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_institutionId);
  }

  static Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }

  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  static Future<void> saveIsGuest(bool value) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool(_isGuestKey, value);
}

static Future<bool> getIsGuest() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getBool(_isGuestKey) ?? false;
}
}