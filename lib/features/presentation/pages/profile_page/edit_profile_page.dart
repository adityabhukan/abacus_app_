import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'viewmodel/profile_viewmodel.dart';

class EditProfilePage extends StatefulWidget {
  final String firstName;
  final String lastName;
  final String displayName;

  const EditProfilePage({
    super.key,
    required this.firstName,
    required this.lastName,
    required this.displayName,
  });

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  late final TextEditingController firstNameController;
  late final TextEditingController lastNameController;
  late final TextEditingController displayNameController;

  @override
  void initState() {
    super.initState();

    firstNameController =
        TextEditingController(text: widget.firstName);

    lastNameController =
        TextEditingController(text: widget.lastName);

    displayNameController =
        TextEditingController(text: widget.displayName);
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    displayNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ProfileViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Profile"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            TextField(
              controller: firstNameController,
              decoration: const InputDecoration(
                labelText: "First Name",
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: lastNameController,
              decoration: const InputDecoration(
                labelText: "Last Name",
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: displayNameController,
              decoration: const InputDecoration(
                labelText: "Display Name",
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: vm.isLoading
                    ? null
                    : () async {
                        final success =
                            await vm.updateProfile(
                          firstName:
                              firstNameController.text.trim(),
                          lastName:
                              lastNameController.text.trim(),
                          displayName:
                              displayNameController.text.trim(),
                        );

                        if (!context.mounted) return;

                        if (success) {
                          ScaffoldMessenger.of(context)
                              .showSnackBar(
                            const SnackBar(
                              content: Text(
                                "Profile Updated Successfully",
                              ),
                            ),
                          );

                          Navigator.pop(context);
                        } else {
                          ScaffoldMessenger.of(context)
                              .showSnackBar(
                            SnackBar(
                              content:
                                  Text(vm.errorMessage),
                            ),
                          );
                        }
                      },
                child: vm.isLoading
                    ? const CircularProgressIndicator()
                    : const Text("Update Profile"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}