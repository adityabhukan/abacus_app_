class PracticeResult {
  final int totalQuestions;
  final int attempted;
  final int correct;
  final int wrong;
  final int skipped;
  final int score;
  final double accuracy;
  final int totalTimeMs;
  final DateTime? completedAt;

  const PracticeResult({
    required this.totalQuestions,
    required this.attempted,
    required this.correct,
    required this.wrong,
    required this.skipped,
    required this.score,
    required this.accuracy,
    required this.totalTimeMs,
    required this.completedAt,
  });
}