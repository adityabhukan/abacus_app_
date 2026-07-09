import 'package:abacus_app11/features/presentation/pages/login_page/viewmodel/login_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


import 'dashboard.dart';

class SuperAdminLoginPage extends StatefulWidget {
  const SuperAdminLoginPage({super.key});

  @override
  State<SuperAdminLoginPage> createState() =>
      _SuperAdminLoginPageState();
}

class _SuperAdminLoginPageState
    extends State<SuperAdminLoginPage> {

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  Future<void> login() async {

    final vm = context.read<LoginViewModel>();

    final response = await vm.login(

      email: emailController.text.trim(),

      password: passwordController.text.trim(),

    );

    print(response);

    if (response["success"] == true) {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const SuperAdminDashboard(),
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

      appBar: AppBar(
        title: const Text("Super Admin Login"),
        backgroundColor: Colors.blue,
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: "Email",
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Password",
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(

              width: double.infinity,

              child: ElevatedButton(

                onPressed: login,

                child: const Text("LOGIN"),

              ),

            ),

          ],

        ),

      ),

    );

  }

}