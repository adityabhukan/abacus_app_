class AnswerModel {
  final int seq;
  final int? givenAnswer;
  final int timeMs;
  final bool skippedFlag;

  AnswerModel({
    required this.seq,
    required this.givenAnswer,
    required this.timeMs,
    required this.skippedFlag,
  });

  Map<String, dynamic> toJson() {
    return {
      "seq": seq,
      "givenAnswer": givenAnswer,
      "timeMs": timeMs,
      "skippedFlag": skippedFlag,
    };
  }
}