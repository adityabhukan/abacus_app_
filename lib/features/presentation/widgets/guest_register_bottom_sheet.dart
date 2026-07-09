import 'package:flutter/material.dart';

class GuestRegisterBottomSheet extends StatelessWidget {
  final VoidCallback onRegister;

  const GuestRegisterBottomSheet({
    super.key,
    required this.onRegister,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.emoji_events,
            color: Colors.orange,
            size: 60,
          ),
          const SizedBox(height: 20),
          const Text(
            "Save Your Progress",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            "You're practicing as a Guest.\nCreate an account to unlock all features.",
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),

          const ListTile(
            leading: Icon(Icons.check_circle, color: Colors.green),
            title: Text("Save Practice History"),
          ),

          const ListTile(
            leading: Icon(Icons.check_circle, color: Colors.green),
            title: Text("Track Progress"),
          ),

          const ListTile(
            leading: Icon(Icons.check_circle, color: Colors.green),
            title: Text("Sync Across Devices"),
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onRegister,
              child: const Text("Register Now"),
            ),
          ),

          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Maybe Later"),
          ),
        ],
      ),
    );
  }
}