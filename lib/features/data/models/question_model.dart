import '../../domain/entities/question.dart';

class QuestionModel extends Question {
  QuestionModel({
    required super.seq,
    required super.expression,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) {
    return QuestionModel(
      seq: json["seq"] ?? 0,
      expression: json["expression"] ?? "",
    );
  }
}