class UserModel {
  final String? id;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? role;
  final String? instituteId;
  final String? token;

  UserModel({
    this.id,
    this.firstName,
    this.lastName,
    this.email,
    this.role,
    this.instituteId,
    this.token,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json["_id"]?.toString(),
      firstName: json["firstName"]?.toString(),
      lastName: json["lastName"]?.toString(),
      email: json["email"]?.toString(),
      role: json["role"]?.toString(),
      instituteId: json["instituteId"]?.toString(),
      token: json["token"]?.toString(),
    );
  }
}