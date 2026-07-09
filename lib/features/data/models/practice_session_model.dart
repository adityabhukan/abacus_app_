import '../../domain/entities/practice_session.dart';
import 'question_model.dart';

class PracticeSessionModel extends PracticeSession {
  PracticeSessionModel({
    required super.id,
    required super.status,
    required super.mode,
    required super.questions,
  });

  factory PracticeSessionModel.fromJson(
      Map<String, dynamic> json) {
    return PracticeSessionModel(
      id: json["_id"] ?? "",
      status: json["status"] ?? "",
      mode: json["mode"] ?? "",
      questions: (json["questions"] as List? ?? [])
          .map((e) => QuestionModel.fromJson(e))
          .toList(),
    );
  }
}