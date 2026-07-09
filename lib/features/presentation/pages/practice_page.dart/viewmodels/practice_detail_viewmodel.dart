import 'package:flutter/material.dart';

import '../../../../domain/entities/practice_detail_entity.dart';
import '../../../../domain/repositories/practice_repository.dart';

class PracticeDetailViewModel extends ChangeNotifier {
  final PracticeRepository repository;

  PracticeDetailViewModel(this.repository);

  bool isLoading = false;
 String? error;

Map<String, String> fieldErrors = {};

  PracticeDetail? detail;

  Future<void> loadPracticeDetail(
    String sessionId,
  ) async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      detail = await repository.getPracticeDetail(
        sessionId,
      );
    } catch (e) {
      error = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }

  void clearDetail() {
    detail = null;
    error = null;
    notifyListeners();
  }
}