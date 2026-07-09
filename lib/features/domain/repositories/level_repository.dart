import '../../../core/constants/api_constant.dart';
import '../../../core/network/api_service.dart';

class LevelRepository {
  final ApiService _api = ApiService();

  /// ----------------------------
  /// Get All Levels
  /// GET /levels
  /// ----------------------------
  Future<Map<String, dynamic>> getLevels() async {
    return await _api.get(
      ApiConstants.levels,
      requiresAuth: true,
    );
  }

  /// ----------------------------
  /// Get Level Details
  /// GET /levels/:id
  /// ----------------------------
  Future<Map<String, dynamic>> getLevelById(
    String levelId,
  ) async {
    return await _api.get(
      "${ApiConstants.levels}/$levelId",
      requiresAuth: true,
    );
  }
}