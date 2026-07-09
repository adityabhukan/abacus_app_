import '../../domain/entities/practice_detail_entity.dart';

class PracticeQuestionDetailModel extends PracticeQuestionDetail {
  const PracticeQuestionDetailModel({
    required super.seq,
    required super.expression,
    required super.correctAnswer,
    required super.givenAnswer,
    required super.isCorrect,
    required super.timeMs,
    required super.skippedFlag,
  });

  factory PracticeQuestionDetailModel.fromJson(
      Map<String, dynamic> json) {
    return PracticeQuestionDetailModel(
      seq: json["seq"] ?? 0,
      expression: json["expression"] ?? "",
      correctAnswer: json["correctAnswer"] ?? 0,
      givenAnswer: json["givenAnswer"],
      isCorrect: json["isCorrect"],
      timeMs: json["timeMs"],
      skippedFlag: json["skippedFlag"] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "seq": seq,
      "expression": expression,
      "correctAnswer": correctAnswer,
      "givenAnswer": givenAnswer,
      "isCorrect": isCorrect,
      "timeMs": timeMs,
      "skippedFlag": skippedFlag,
    };
  }
}

class PracticeDetailModel extends PracticeDetail {
  const PracticeDetailModel({
    required super.id,
    required super.mode,
    required super.status,
    required super.levelName,
    required super.templateName,
    required super.score,
    required super.accuracy,
    required super.totalQuestions,
    required super.attempted,
    required super.correct,
    required super.wrong,
    required super.totalTimeMs,
    required super.avgTimeMs,
    required super.startedAt,
    required super.updatedAt,
    required super.questions,
  });

  factory PracticeDetailModel.fromJson(
      Map<String, dynamic> json) {
    final metrics =
        json["metrics"] as Map<String, dynamic>? ?? {};

    final level =
        json["levelId"] as Map<String, dynamic>? ?? {};

    final template =
        json["templateId"] as Map<String, dynamic>? ?? {};

    final questions =
        (json["questions"] as List? ?? [])
            .map(
              (e) => PracticeQuestionDetailModel.fromJson(
                e,
              ),
            )
            .toList();

    return PracticeDetailModel(
      id: json["_id"] ?? "",

      mode: json["mode"] ?? "",
      status: json["status"] ?? "",

      levelName: level["name"] ?? "",
      templateName: template["name"] ?? "",

      score: metrics["score"] ?? 0,
      accuracy: (metrics["accuracy"] ?? 0).toDouble(),

      totalQuestions: metrics["totalQuestions"] ?? 0,
      attempted: metrics["attempted"] ?? 0,
      correct: metrics["correct"] ?? 0,
      wrong: metrics["wrong"] ?? 0,

      totalTimeMs: metrics["totalTimeMs"] ?? 0,
      avgTimeMs: metrics["avgTimeMs"] ?? 0,

      startedAt: DateTime.parse(json["startedAt"]),
      updatedAt: DateTime.parse(json["updatedAt"]),

      questions: questions,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "mode": mode,
      "status": status,
      "levelName": levelName,
      "templateName": templateName,
      "metrics": {
        "score": score,
        "accuracy": accuracy,
        "totalQuestions": totalQuestions,
        "attempted": attempted,
        "correct": correct,
        "wrong": wrong,
        "totalTimeMs": totalTimeMs,
        "avgTimeMs": avgTimeMs,
      },
      "startedAt": startedAt.toIso8601String(),
      "updatedAt": updatedAt.toIso8601String(),
      "questions": questions
          .map((e) => (e as PracticeQuestionDetailModel).toJson())
          .toList(),
    };
  }
}