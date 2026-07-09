
import 'package:abacus_app11/core/storage/local_storage.dart';
import 'package:abacus_app11/core/storage/session_manager.dart' show SessionManager;
import 'package:abacus_app11/features/presentation/pages/login_page/viewmodel/login_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../home_page/home_page.dart';
import '../signup_page/sign_up_page.dart';
import '../signup_page/widgets/social_button.dart';
import '../super_admin/dashboard.dart';
import '../institution_admin/dashboard.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
   TextEditingController emailController = TextEditingController();
   TextEditingController passwordController = TextEditingController();
   TextEditingController instituteController = TextEditingController();

  bool obscurePassword = true;
  
  Null get userName => null;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    instituteController.dispose();
    super.dispose();
  }

  Future<void> login() async {

  if (emailController.text.trim().isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Please enter email"),
      ),
    );
    return;
  }

  if (passwordController.text.trim().isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Please enter password"),
      ),
    );
    return;
  }

  final vm = context.read<LoginViewModel>();

  final response = await vm.login(

    email: emailController.text.trim(),

    password: passwordController.text.trim(),

    instituteId: instituteController.text.trim(),

  );

  print(response);

  if (!mounted) return;

  if (response["success"] == true) {

    ScaffoldMessenger.of(context).showSnackBar(

      SnackBar(

        content: Text(
          response["message"] ?? "Login Successful",
        ),

      ),

    );

    final data = response["data"] ?? {};

final user = data["user"] ?? {};

final roles = user["roles"] as List? ?? [];

final role = roles.isNotEmpty
    ? roles.first.toString().toUpperCase()
    : "";


switch (role) {
  case "SUPER_ADMIN":
    var page = const SuperAdminDashboard();
    break;

  case "INSTITUTION_ADMIN":
    var page = const InstitutionDashboard();
    break;

  case "STUDENT":
    var page = const HomePage(userName: null);
    break;

  case "PARENT":
    var page = const HomePage(userName: null);
    break;

  default:
    var page = const HomePage(userName: null);
}



SessionManager.accessToken = data["accessToken"] ?? "";
SessionManager.refreshToken = data["refreshToken"] ?? "";

SessionManager.userId = user["id"] ?? "";
SessionManager.email = user["email"] ?? "";
SessionManager.institutionId = user["instituteId"] ?? "";


SessionManager.role =
    roles.isNotEmpty ? roles.first.toString() : "";

await LocalStorage.saveToken(SessionManager.accessToken);
await LocalStorage.saveRefreshToken(SessionManager.refreshToken);
await LocalStorage.saveUserId(SessionManager.userId);
await LocalStorage.saveEmail(SessionManager.email);
await LocalStorage.saveInstitutionId(SessionManager.institutionId);
await LocalStorage.saveRole(SessionManager.role);
Navigator.pushReplacement(
  context,
  MaterialPageRoute(
    builder: (_) => HomePage(userName: userName),
  ),
);

  } else {

    ScaffoldMessenger.of(context).showSnackBar(

      SnackBar(

        content: Text(
          response["message"] ?? "Login Failed",
        ),

      ),

    );

  }

}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade50,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Container(
            padding: EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  blurRadius: 10,
                  color: Colors.black12,
                  offset: Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Center(
                  child: Container(
                  width: 72,
                  height: 72,
                  decoration:  BoxDecoration(
                  color: Color(0xFF0D47A1),
                  shape: BoxShape.circle,
                ),
                  child: Center(
              child: Icon(
                Icons.calculate_rounded,
                color: Colors.white,
                size: 34,
              ),
            ),
          ),
        ),
                SizedBox(height: 20),
                Text(
                  "Abacus Master",
                  style: TextStyle(
                    color: Color(0xFF0D47A1),
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  "Welcome Back",
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
                SizedBox(height: 30),
                Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
  "Institute ID",
  style: TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
  ),
),

const SizedBox(height: 10),

const SizedBox(height: 20),

TextField(
  controller: instituteController,
  decoration: InputDecoration(
    hintText: "Institution ID (Optional)",

    prefixIcon: const Icon(Icons.business),

    filled: true,

    fillColor: const Color(0xffF1F2F6),

    border: OutlineInputBorder(

      borderRadius: BorderRadius.circular(30),

      borderSide: BorderSide.none,

    ),
  ),
),

const SizedBox(height: 20),
                // Email
                 Text(
                  "Email Address",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff1A1A40),
                  ),
                ),
                 SizedBox(height: 10),

                TextField(
                   controller: emailController,
                  decoration: InputDecoration(
                    hintText: "name@example.com",
                    hintStyle:  TextStyle(
                      color: Colors.grey,
                    ),
                    prefixIcon:  Icon(
                      Icons.email_outlined,
                      color: Colors.grey,
                    ),
                    filled: true,
                    fillColor:  Color(0xffF1F2F6),
                    contentPadding:
                         EdgeInsets.symmetric(vertical: 18),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                 SizedBox(height: 25),

                // Password & Forgot Password
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children:  [
                    Text(
                      "Password",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Color(0xff1A1A40),
                      ),
                    ),
                    Text(
                      "Forgot Password?",
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xff0A3D91),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),

                 SizedBox(height: 10),

                TextField(
  controller: passwordController,
  obscureText: obscurePassword,
                  decoration: InputDecoration(
                    hintText: "••••••••",
                    hintStyle: TextStyle(
                      color: Colors.grey,
                    ),
                    prefixIcon:  Icon(
                      Icons.lock_outline,
                      color: Colors.grey,
                    ),
                    suffixIcon: IconButton(
  icon: Icon(
    obscurePassword
        ? Icons.visibility_off_outlined
        : Icons.visibility_outlined,
    color: Colors.grey,
  ),
  onPressed: () {
    setState(() {
      obscurePassword = !obscurePassword;
    });
  },
),
                    filled: true,
                    fillColor:  Color(0xffF1F2F6),
                    contentPadding:
                         EdgeInsets.symmetric(vertical: 18),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ],
            ),
          
        

                SizedBox(height: 20),

                

                Container(
  width: double.infinity,
  height: 50,
  decoration: BoxDecoration(
    color:  Color(0xFF004AAD),
    borderRadius: BorderRadius.circular(40),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha: 0.15),
        blurRadius: 8,
        offset:  Offset(0, 4),
      ),
    ],
  ),
  child: Material(
    color: Colors.transparent,
    child: InkWell(
      borderRadius: BorderRadius.circular(40),
      onTap: () async {

  if (context.read<LoginViewModel>().isLoading) return;

  await login();

},
      child:  Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Login",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
            SizedBox(width: 10),
            Icon(
              Icons.arrow_forward,
              color: Colors.white,
              size: 24,
            ),
          ],
        ),
      ),
    ),
  ),
),

      SizedBox(height: 20),

      SizedBox(
  width: double.infinity,
  height: 50,
  child: OutlinedButton(
    onPressed: () async {
      final vm = context.read<LoginViewModel>();

      final response = await vm.guestLogin();

      if (!mounted) return;

      if (response["success"] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(response["message"] ?? "Guest Login Successful"),
          ),
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const HomePage(userName: "Guest"),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(response["message"] ?? "Guest Login Failed"),
          ),
        );
      }
    },
    child: const Text(
      "Practice as Guest",
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
    ),
  ),
),

      SizedBox(height: 20,),

              Column(
      children: [
        // Divider with text
        Row(
          children: [
           Expanded(
              child: Divider(
                color: Colors.grey,
                thickness: 1,
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                "OR CONTINUE WITH",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey,
                ),
              ),
            ),
             Expanded(
              child: Divider(
                color: Colors.grey,
                thickness: 1,
              ),
            ),
          ],
        ),]),

        SizedBox(height: 15,),

               Row(
                children: [
                  Expanded(
                    child: SocialButton(
                      text: "Google",
                      imagePath: "assets/images/google_logo1.png",
                      onTap: () {},
                    ),
                  ),

                  const SizedBox(width: 12),

                  // Expanded(
                  //   child: SocialButton(
                  //     text: "Apple",
                  //     imagePath: "assets/apple.png",
                  //     onTap: () {},
                  //   ),
                  // ),
                ],
              ),
                SizedBox(height: 20),

                Wrap(
                  alignment: WrapAlignment.center,
                  children: [
                        Text(
                        "Don't have an account? ",
                        style: TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                    ),
                  ),
                GestureDetector(
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SignupScreen(),
      ),
    );
  },
  child: const Text(
    "Create an Account",
    style: TextStyle(
      color: Colors.blue,
      fontSize: 14,
      fontWeight: FontWeight.bold,
    ),
  ),
),
          ],
        ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}