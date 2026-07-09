import 'package:abacus_app11/core/constants/api_constant.dart';
import 'package:abacus_app11/core/network/api_service.dart';

import '../../domain/entities/practice_detail_entity.dart';
import '../../domain/entities/practice_history_entity.dart';
import '../../domain/entities/practice_result_entity.dart';
import '../../domain/entities/practice_session.dart';
import '../../domain/repositories/practice_repository.dart';

import '../models/answer_model.dart';
import '../models/practice_detail_model.dart';
import '../models/practice_history_model.dart';
import '../models/practice_result_model.dart';
import '../models/practice_session_model.dart';

class PracticeRepositoryImpl implements PracticeRepository {
  final ApiService apiService;

  PracticeRepositoryImpl(this.apiService);
  
 


  @override
Future<PracticeResult> submitPractice(
  String sessionId,
  List<AnswerModel> answers,
) async {
  final response = await apiService.post(
    "${ApiConstants.practice}/$sessionId/submit",
    {
      "answers": answers.map((e) => e.toJson()).toList(),
    },
    requiresAuth: true,
  );

  if (response["success"] != true) {
    throw Exception(
      response["message"] ?? "Practice submission failed",
    );
  }

  return PracticeResultModel.fromJson(response);
}

  @override
  Future<bool> abandonPractice(String sessionId) async {
    final response = await apiService.patch(
      ApiConstants.abandonPractice(sessionId),
      {},
      requiresAuth: true,
    );

    if (response["success"] == true) {
      return true;
    }

    throw Exception(
      response["message"] ?? "Failed to abandon practice session.",
    );
  }

  @override
  Future<PracticeSession> startSession({
    required String templateId,
    required String mode,
    required int numQuestions,
  }) async {
    final response = await apiService.post(
      ApiConstants.practiceStart,
      {
        "templateId": templateId,
        "mode": mode,
        "numQuestions": numQuestions,
        "source": "mobile",
      },
      requiresAuth: true,
    );

    if (response["success"] != true) {
      throw Exception(response["message"]);
    }

    final model = PracticeSessionModel.fromJson(
    response["data"]);
    return model;
  }

@override
Future<List<PracticeHistory>> getPracticeHistory({
  int page = 1,
  int limit = 20,
}) async {
  final response = await apiService.get(
    "${ApiConstants.practiceHistory}?page=$page&limit=$limit",
    requiresAuth: true,
  );

  if (response["success"] != true) {
    throw Exception(
      response["message"] ?? "Failed to load practice history.",
    );
  }

  final List data = response["data"] ?? [];

  return data
      .map(
        (item) => PracticeHistoryModel.fromJson(item),
      )
      .toList();
}

@override
Future<PracticeDetail> getPracticeDetail(
  String sessionId,
) async {
  final response = await apiService.get(
    ApiConstants.practiceDetail(sessionId),
    requiresAuth: true,
  );

  if (response["success"] != true) {
    throw Exception(
      response["message"] ?? "Failed to load practice detail.",
    );
  }

  return PracticeDetailModel.fromJson(
    response["data"],
  );
}
}