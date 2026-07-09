class LevelModel {
  final String id;
  final String name;
  final String description;
  final int order;
  final bool isActive;

  final List<String> operations;

  final int digits;
  final int rows;

  final int minRange;
  final int maxRange;

  final bool guestAccessible;

  LevelModel({
    required this.id,
    required this.name,
    required this.description,
    required this.order,
    required this.isActive,
    required this.operations,
    required this.digits,
    required this.rows,
    required this.minRange,
    required this.maxRange,
    required this.guestAccessible,
  });

  factory LevelModel.fromJson(Map<String, dynamic> json) {
    final recommended =
        json["recommendedPractice"] ?? {};

    final range =
        recommended["range"] ?? {};

    return LevelModel(
      id: json["_id"] ?? "",

      name: json["name"] ?? "",

      description: json["description"] ?? "",

      order: json["order"] ?? 0,

      isActive: json["isActive"] ?? false,

      operations:
          List<String>.from(
        recommended["operations"] ?? [],
      ),

      digits: recommended["digits"] ?? 0,

      rows: recommended["rows"] ?? 0,

      minRange: range["min"] ?? 0,

      maxRange: range["max"] ?? 0,

      guestAccessible:
          json["guestAccessible"] ?? false,
    );
  }
}