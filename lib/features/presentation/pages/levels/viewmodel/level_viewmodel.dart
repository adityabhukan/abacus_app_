import 'package:abacus_app11/features/data/models/level_model.dart';
import 'package:abacus_app11/features/domain/repositories/level_repository.dart';
import 'package:flutter/material.dart';

class LevelViewModel extends ChangeNotifier {
  final LevelRepository _repository = LevelRepository();

  /// ----------------------------
  /// State
  /// ----------------------------

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String _errorMessage = "";
  String get errorMessage => _errorMessage;

  List<LevelModel> _levels = [];
  List<LevelModel> get levels => _levels;

  LevelModel? _selectedLevel;
  LevelModel? get selectedLevel => _selectedLevel;

  /// ----------------------------
  /// Get All Levels
  /// ----------------------------

  Future<void> getLevels() async {
    _isLoading = true;
    _errorMessage = "";
    notifyListeners();

    try {
      final response = await _repository.getLevels();

      if (response["success"] == true) {
        final List<dynamic> data = response["data"] ?? [];

        _levels = data
            .map((e) => LevelModel.fromJson(e))
            .toList();
      } else {
        _errorMessage =
            response["message"] ?? "Unable to load levels";
      }
    } catch (e) {
      _errorMessage = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  /// ----------------------------
  /// Get Single Level
  /// ----------------------------

  Future<void> getLevelById(String id) async {
    _isLoading = true;
    _errorMessage = "";
    notifyListeners();

    try {
      final response =
          await _repository.getLevelById(id);

      if (response["success"] == true) {
        _selectedLevel =
            LevelModel.fromJson(response["data"]);
      } else {
        _errorMessage =
            response["message"] ?? "Unable to load level";
      }
    } catch (e) {
      _errorMessage = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  /// ----------------------------
  /// Refresh
  /// ----------------------------

  Future<void> refreshLevels() async {
    await getLevels();
  }

  /// ----------------------------
  /// Clear Selected Level
  /// ----------------------------

  void clearSelectedLevel() {
    _selectedLevel = null;
    notifyListeners();
  }
}