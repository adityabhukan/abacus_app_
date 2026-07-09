class ValidationError {
  final String? message;
  final Map<String, String> fieldErrors;

  ValidationError({
    this.message,
    required this.fieldErrors,
  });

  factory ValidationError.fromJson(Map<String, dynamic> json) {
    final errors =
        json["errors"]?["fieldErrors"] as Map<String, dynamic>? ?? {};

    return ValidationError(
      message: json["message"],
      fieldErrors: errors.map(
        (key, value) => MapEntry(key, value.toString()),
      ),
    );
  }
}