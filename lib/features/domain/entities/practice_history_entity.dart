class PracticeHistory {
  final String id;
  final String mode;
  final String status;

  final int totalQuestions;
  final int attempted;
  final int correct;
  final int wrong;

  final int score;
  final double accuracy;

  final int totalTimeMs;
  final int avgTimeMs;

  final String source;

  final DateTime startedAt;
  final DateTime updatedAt;
  final DateTime? completedAt;

  const PracticeHistory({
    required this.id,
    required this.mode,
    required this.status,
    required this.totalQuestions,
    required this.attempted,
    required this.correct,
    required this.wrong,
    required this.score,
    required this.accuracy,
    required this.totalTimeMs,
    required this.avgTimeMs,
    required this.source,
    required this.startedAt,
    required this.updatedAt,
    this.completedAt,
  });
}