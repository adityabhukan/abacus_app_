import 'package:flutter/material.dart';

import '../../../../data/models/answer_model.dart';
import '../../../../domain/entities/practice_result_entity.dart';
import '../../../../domain/entities/practice_session.dart';
import '../../../../domain/repositories/practice_repository.dart';

class PracticeViewModel extends ChangeNotifier {
  final PracticeRepository repository;

  PracticeViewModel(this.repository);

  bool isLoading = false;
  bool isAbandoning = false;

  String? error;

Map<String, String> fieldErrors = {};

  PracticeSession? session;
  PracticeResult? practiceResult;

  Future<void> startSession({
    required String templateId,
    required String mode,
    required int numQuestions,
  }) async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      session = await repository.startSession(
        templateId: templateId,
        mode: mode,
        numQuestions: numQuestions,
      );
    } catch (e) {
  error = e is Exception
      ? e.toString().replaceFirst("Exception: ", "")
      : "Something went wrong";
}

    isLoading = false;
    notifyListeners();
  }

  void clearSession() {
  session = null;
  practiceResult = null;
  error = null;
  notifyListeners();
}

  Future<PracticeResult?> submitPractice(
  List<AnswerModel> answers,
) async {
  if (session == null) return null;

  isLoading = true;
  error = null;
  notifyListeners();

  try {
    practiceResult = await repository.submitPractice(
      session!.id,
      answers,
    );

    return practiceResult;
  } catch (e) {
  error = e is Exception
      ? e.toString().replaceFirst("Exception: ", "")
      : "Something went wrong";
} finally {
    isLoading = false;
    notifyListeners();
  }
}


Future<bool> abandonPractice() async {
  if (session == null) return false;

  isAbandoning = true;
  error = null;
  notifyListeners();

  try {
    await repository.abandonPractice(session!.id);

    session = null;

    return true;
  } catch (e) {
    error = e.toString();
    return false;
  } finally {
    isAbandoning = false;
    notifyListeners();
  }
}
}