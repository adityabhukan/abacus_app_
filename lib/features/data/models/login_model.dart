class LoginModel {

  bool success;

  String message;

  Map<String,dynamic>? data;

  LoginModel({

    required this.success,

    required this.message,

    this.data,

  });

  factory LoginModel.fromJson(Map<String,dynamic> json){

    return LoginModel(

      success: json["success"] ?? false,

      message: json["message"] ?? "",

      data: json["data"],

    );

  }

}