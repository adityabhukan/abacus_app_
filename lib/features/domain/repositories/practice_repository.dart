import '../../data/models/answer_model.dart';
import '../entities/practice_detail_entity.dart';
import '../entities/practice_history_entity.dart';
import '../entities/practice_result_entity.dart';
import '../entities/practice_session.dart';

abstract class PracticeRepository {
  Future<PracticeSession> startSession({
    required String templateId,
    required String mode,
    required int numQuestions,
  });

  Future<PracticeResult> submitPractice(
    String sessionId,
    List<AnswerModel> answers,
  );

  Future<bool> abandonPractice(String sessionId);

  // NEW
  Future<List<PracticeHistory>> getPracticeHistory({
    required int page,
    required int limit,
  });

  Future<PracticeDetail> getPracticeDetail(
    String sessionId,
  );
}