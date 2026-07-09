import 'package:flutter/material.dart';

class DashboardCard extends StatelessWidget {

  final IconData icon;

  final String title;

  final VoidCallback onTap;

  const DashboardCard({

    super.key,

    required this.icon,

    required this.title,

    required this.onTap,

  });

  @override
  Widget build(BuildContext context) {

    return Card(

      elevation: 5,

      child: InkWell(

        onTap: onTap,

        child: SizedBox(

          height: 130,

          child: Column(

            mainAxisAlignment: MainAxisAlignment.center,

            children: [

              Icon(

                icon,

                size: 45,

                color: Colors.blue,

              ),

              const SizedBox(height: 12),

              Text(

                title,

                style: const TextStyle(

                  fontWeight: FontWeight.bold,

                  fontSize: 16,

                ),

              )

            ],

          ),

        ),

      ),

    );

  }

}