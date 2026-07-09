import 'range_model.dart';

class RecommendedPracticeModel {
  final List<String> operations;
  final int digits;
  final int rows;
  final RangeModel range;

  const RecommendedPracticeModel({
    required this.operations,
    required this.digits,
    required this.rows,
    required this.range,
  });

  factory RecommendedPracticeModel.fromJson(
      Map<String, dynamic> json) {
    return RecommendedPracticeModel(
      operations:
          List<String>.from(json["operations"] ?? []),
      digits: json["digits"] ?? 0,
      rows: json["rows"] ?? 0,
      range: RangeModel.fromJson(
        json["range"] ?? {},
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "operations": operations,
      "digits": digits,
      "rows": rows,
      "range": range.toJson(),
    };
  }
}