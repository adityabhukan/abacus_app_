import 'package:abacus_app11/features/presentation/pages/institution_admin/viewmodel/login_page_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'dashboard.dart';

class InstitutionLoginPage extends StatefulWidget {

  const InstitutionLoginPage({super.key});

  @override
  State<InstitutionLoginPage> createState() =>
      _InstitutionLoginPageState();
}

class _InstitutionLoginPageState
    extends State<InstitutionLoginPage> {

  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  Future<void> login() async {

    final vm =
        context.read<InstitutionLoginViewModel>();

    final response = await vm.login(

      email: emailController.text,

      password: passwordController.text,

    );

    if (response["success"] == true) {

      Navigator.pushReplacement(

        context,

        MaterialPageRoute(

          builder: (_) =>
              const InstitutionDashboard(),

        ),

      );

    } else {

      ScaffoldMessenger.of(context).showSnackBar(

        SnackBar(

          content: Text(

            response["message"],

          ),

        ),

      );

    }

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text("Institution Login"),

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