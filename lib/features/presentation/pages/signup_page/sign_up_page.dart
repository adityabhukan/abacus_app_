
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../login_page/login_page.dart';
import 'viewmodel/signup_viewmodel.dart';
import 'widgets/custom_textfield.dart';
import 'widgets/primary_button.dart';
import 'widgets/role_button.dart';
import 'widgets/social_button.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
final TextEditingController fNameController = TextEditingController();
final TextEditingController lNameController = TextEditingController();
final TextEditingController emailController = TextEditingController();
final TextEditingController pwdController = TextEditingController();
final TextEditingController instituteidController = TextEditingController();
  bool isStudent = true;

@override
void dispose() {
  fNameController.dispose();
  lNameController.dispose();
  emailController.dispose();
  pwdController.dispose();
  instituteidController.dispose();
  super.dispose();
}

Future<void> signup() async {
  if (fNameController.text.isEmpty ||
      lNameController.text.isEmpty ||
      emailController.text.isEmpty ||
      pwdController.text.isEmpty ||
      instituteidController.text.isEmpty) {

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Please fill all fields")),
    );
    return;
  }

  final vm = context.read<SignupViewModel>();

  final response = await vm.signup(
    firstName: fNameController.text.trim(),
    lastName: lNameController.text.trim(),
    email: emailController.text.trim(),
    password: pwdController.text.trim(), 
    instituteId: instituteidController.text.trim(),
  );

  print(response);

  if (!mounted) return;

if (response["success"] == true) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        response["message"] ?? "Registration Successful",
      ),
    ),
  );

  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (_) => const LoginPage(),
    ),
  );
} else {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        response["message"] ?? "Registration Failed",
      ),
    ),
  );
}
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF6F7FB),

      

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: const [
            Icon(
              Icons.calculate,
              color: Color(0xff0A3D91),
              size: 22,
            ),
            SizedBox(width: 8),
            Text(
              "Abacus Master",
              style: TextStyle(
                color: Color(0xff0A3D91),
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () { Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const LoginPage(),
      ),
    );},
            child: const Text(
              "Login",
              style: TextStyle(
                color: Color(0xff0A3D91),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        padding: const EdgeInsets.all(18),
        child: Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              const Text(
                "Join the Masters",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff0A3D91),
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                "Create your account to start your\njourney.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 15,
                ),
              ),

              const SizedBox(height: 25),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "I am a...",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: RoleButton(
                      title: "Student",
                      icon: Icons.school,
                      selected: isStudent,
                      onTap: () {
                        setState(() {
                          isStudent = true;
                        });
                      },
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: RoleButton(
                      title: "Parent",
                      icon: Icons.people,
                      selected: !isStudent,
                      onTap: () {
                        setState(() {
                          isStudent = false;
                        });
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 22),

             CustomTextField(
  controller: fNameController,
  hint: "First Name",
  icon: Icons.person_outline,
),

const SizedBox(height: 16),

CustomTextField(
  controller: lNameController,
  hint: "Last Name",
  icon: Icons.person_outline,
),



const SizedBox(height: 16),

CustomTextField(
  controller: emailController,
  hint: "Email Address",
  icon: Icons.email_outlined,
),

const SizedBox(height: 16),

CustomTextField(
  controller: pwdController,
  hint: "Password",
  icon: Icons.lock_outline,
  obscureText: true,
),

const SizedBox(height: 16),

CustomTextField(
  controller: instituteidController,
  hint: "Institute ID",
icon: Icons.business,
obscureText: false,
),

              const SizedBox(height: 28),

              Consumer<SignupViewModel>(
  builder: (context, vm, child) {
    return PrimaryButton(
      text: vm.isLoading ? "Please Wait..." : "Sign Up",
      onTap: vm.isLoading ? () {} : signup,
    );
  },
),

              const SizedBox(height: 30),

              Row(
                children: const [
                  Expanded(child: Divider()),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      "OR CONTINUE WITH",
                      style: TextStyle(
                        color: Colors.grey,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  Expanded(child: Divider()),
                ],
              ),

              const SizedBox(height: 22),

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

              const SizedBox(height: 22),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Already have an account? ",
                    style: TextStyle(color: Colors.grey),
                  ),
                  GestureDetector(
                    onTap: () { Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const LoginPage(),
      ),
    );},
                    child: const Text(
                      "Login",
                      style: TextStyle(
                        color: Color(0xff0A3D91),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}