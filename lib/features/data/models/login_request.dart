class LoginRequest {

  final String email;
  final String password;
  final String? instituteId;

  LoginRequest({

    required this.email,
    required this.password,
    this.instituteId,

  });

  Map<String,dynamic> toJson(){

    return{

      "email":email,
      "password":password,

      if(instituteId!=null)
        "instituteId":instituteId

    };

  }

}