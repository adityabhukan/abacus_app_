import 'package:flutter/material.dart';

import '../../../../domain/entities/practice_history_entity.dart';
import '../../../../domain/repositories/practice_repository.dart';

class PracticeHistoryViewModel extends ChangeNotifier {
  final PracticeRepository repository;

  PracticeHistoryViewModel(this.repository);

  bool isLoading = false;
  String? error;

Map<String, String> fieldErrors = {};
  List<PracticeHistory> history = [];

  int page = 1;
  final int limit = 20;

  bool hasMore = true;

  Future<void> loadHistory({
    bool refresh = false,
  }) async {
    if (isLoading) return;

    if (!refresh && !hasMore) return;

    if (refresh) {
      page = 1;
      history.clear();
      hasMore = true;
    }

    isLoading = true;
    error = null;
    notifyListeners();

    try {
      final result = await repository.getPracticeHistory(
        page: page,
        limit: limit,
      );

      if (refresh) {
        history = result;
      } else {
        history.addAll(result);
      }

      hasMore = result.length == limit;

      if (hasMore) {
        page++;
      }
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refreshHistory() async {
    await loadHistory(refresh: true);
  }

  void clearHistory() {
    history.clear();
    page = 1;
    hasMore = true;
    error = null;
    notifyListeners();
  }
}