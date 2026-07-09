import '../../domain/entities/practice_history_entity.dart';

class PracticeHistoryModel extends PracticeHistory {
  const PracticeHistoryModel({
    required super.id,
    required super.mode,
    required super.status,
    required super.totalQuestions,
    required super.attempted,
    required super.correct,
    required super.wrong,
    required super.score,
    required super.accuracy,
    required super.totalTimeMs,
    required super.avgTimeMs,
    required super.source,
    required super.startedAt,
    required super.updatedAt,
    super.completedAt,
  });

  factory PracticeHistoryModel.fromJson(Map<String, dynamic> json) {
    final metrics = json["metrics"] as Map<String, dynamic>? ?? {};

    return PracticeHistoryModel(
      id: json["_id"] ?? "",

      mode: json["mode"] ?? "",
      status: json["status"] ?? "",

      totalQuestions: metrics["totalQuestions"] ?? 0,
      attempted: metrics["attempted"] ?? 0,
      correct: metrics["correct"] ?? 0,
      wrong: metrics["wrong"] ?? 0,

      score: metrics["score"] ?? 0,
      accuracy: (metrics["accuracy"] ?? 0).toDouble(),

      totalTimeMs: metrics["totalTimeMs"] ?? 0,
      avgTimeMs: metrics["avgTimeMs"] ?? 0,

      source: json["source"] ?? "",

      startedAt: DateTime.parse(json["startedAt"]),
      updatedAt: DateTime.parse(json["updatedAt"]),

      completedAt: json["completedAt"] != null
          ? DateTime.parse(json["completedAt"])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "mode": mode,
      "status": status,
      "metrics": {
        "totalQuestions": totalQuestions,
        "attempted": attempted,
        "correct": correct,
        "wrong": wrong,
        "score": score,
        "accuracy": accuracy,
        "totalTimeMs": totalTimeMs,
        "avgTimeMs": avgTimeMs,
      },
      "source": source,
      "startedAt": startedAt.toIso8601String(),
      "updatedAt": updatedAt.toIso8601String(),
      "completedAt": completedAt?.toIso8601String(),
    };
  }
}