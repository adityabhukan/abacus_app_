class RangeModel {
  final int min;
  final int max;

  const RangeModel({
    required this.min,
    required this.max,
  });

  factory RangeModel.fromJson(Map<String, dynamic> json) {
    return RangeModel(
      min: json["min"] ?? 0,
      max: json["max"] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "min": min,
      "max": max,
    };
  }
}