import '../../domain/entities/practice_result_entity.dart';

class PracticeResultModel extends PracticeResult {
  const PracticeResultModel({
    required super.totalQuestions,
    required super.attempted,
    required super.correct,
    required super.wrong,
    required super.skipped,
    required super.score,
    required super.accuracy,
    required super.totalTimeMs,
    required super.completedAt,
  });

  factory PracticeResultModel.fromJson(Map<String, dynamic> json) {
    final data = json["data"] ?? {};
    final metrics = data["metrics"] ?? {};

    final totalQuestions = metrics["totalQuestions"] ?? 0;
    final attempted = metrics["attempted"] ?? 0;

    return PracticeResultModel(
      totalQuestions: totalQuestions,
      attempted: attempted,
      correct: metrics["correct"] ?? 0,
      wrong: metrics["wrong"] ?? 0,
      skipped: totalQuestions - attempted,
      score: metrics["score"] ?? 0,
      accuracy: (metrics["accuracy"] ?? 0).toDouble(),
      totalTimeMs: metrics["totalTimeMs"] ?? 0,
      completedAt: data["completedAt"] != null
          ? DateTime.parse(data["completedAt"])
          : null,
    );
  }
}