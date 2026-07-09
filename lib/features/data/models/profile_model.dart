class ProfileModel {
  final String id;
  final String institutionId;
  final String email;
  final bool emailVerified;
  final String firstName;
  final String lastName;
  final String displayName;
  final List<String> roles;
  final String status;
  final bool isDeleted;
  final String avatarUrl;

  ProfileModel({
    required this.id,
    required this.institutionId,
    required this.email,
    required this.emailVerified,
    required this.firstName,
    required this.lastName,
    required this.displayName,
    required this.roles,
    required this.status,
    required this.isDeleted,
    required this.avatarUrl,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json["_id"] ?? "",
      institutionId: json["institutionId"] ?? "",
      email: json["email"] ?? "",
      emailVerified: json["emailVerified"] ?? false,
      firstName: json["firstName"] ?? "",
      lastName: json["lastName"] ?? "",
      displayName: json["displayName"] ?? "",
      roles: List<String>.from(json["roles"] ?? []),
      status: json["status"] ?? "",
      isDeleted: json["isDeleted"] ?? false,
      avatarUrl: json["avatarUrl"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "institutionId": institutionId,
      "email": email,
      "emailVerified": emailVerified,
      "firstName": firstName,
      "lastName": lastName,
      "displayName": displayName,
      "roles": roles,
      "status": status,
      "isDeleted": isDeleted,
      "avatarUrl": avatarUrl,
    };
  }
}