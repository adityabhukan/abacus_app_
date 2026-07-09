import 'question.dart';

class PracticeSession {
  final String id;
  final String status;
  final String mode;
  final List<Question> questions;

  const PracticeSession({
    required this.id,
    required this.status,
    required this.mode,
    required this.questions,
  });
}