class PracticeQuestionDetail {
  final int seq;
  final String expression;
  final int correctAnswer;
  final dynamic givenAnswer;
  final bool? isCorrect;
  final int? timeMs;
  final bool skippedFlag;

  const PracticeQuestionDetail({
    required this.seq,
    required this.expression,
    required this.correctAnswer,
    required this.givenAnswer,
    required this.isCorrect,
    required this.timeMs,
    required this.skippedFlag,
  });
}

class PracticeDetail {
  final String id;

  final String mode;
  final String status;

  final String levelName;
  final String templateName;

  final int score;
  final double accuracy;

  final int totalQuestions;
  final int attempted;
  final int correct;
  final int wrong;

  final int totalTimeMs;
  final int avgTimeMs;

  final DateTime startedAt;
  final DateTime updatedAt;

  final List<PracticeQuestionDetail> questions;

  const PracticeDetail({
    required this.id,
    required this.mode,
    required this.status,
    required this.levelName,
    required this.templateName,
    required this.score,
    required this.accuracy,
    required this.totalQuestions,
    required this.attempted,
    required this.correct,
    required this.wrong,
    required this.totalTimeMs,
    required this.avgTimeMs,
    required this.startedAt,
    required this.updatedAt,
    required this.questions,
  });
}