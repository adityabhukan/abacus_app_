class SignupModel {
  final bool success;
  final String message;

  SignupModel({
    required this.success,
    required this.message,
  });

  factory SignupModel.fromJson(Map<String, dynamic> json) {
    return SignupModel(
      success: json["success"] ?? false,
      message: json["message"] ?? "",
    );
  }
}