class ApiConstants {
  static const String baseUrl =
      "https://abacus.backend.io.in/tss-api/v1";

  // AUTH
  static const String login = "$baseUrl/auth/login";
  static const String register = "$baseUrl/auth/register";
  static const String guest = "$baseUrl/auth/guest";
  static const String refresh = "$baseUrl/auth/refresh";
  static const String logout = "$baseUrl/auth/logout";

  // USER
  static const String profile = "$baseUrl/users/me";
  static const String createStudent = "$baseUrl/users/students";

  // INSTITUTION
  static const String institutions = "$baseUrl/institutions";
  

  static const String getProfile = "$baseUrl/users/me";
  static const String updateProfile = "$baseUrl/users/me";
  static const String changePassword = "$baseUrl/users/me/password";

  // LEVELS
  static const String levels = "$baseUrl/levels";
  static String levelDetail(String id) => "$baseUrl/levels/$id";

// PRACTICE
static const String practice = "$baseUrl/practice";
static const String practiceStart = "$practice/start";
static const String practiceHistory = "$practice/history";
static String submitPractice(String sessionId) => "$practice/$sessionId/submit";
static String abandonPractice(String sessionId) => "$practice/$sessionId/abandon";
static String practiceDetail(String sessionId) => "$practice/$sessionId";

}