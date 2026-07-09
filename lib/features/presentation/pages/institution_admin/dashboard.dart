import 'package:abacus_app11/features/presentation/pages/institution_admin/viewmodel/widgets/dashboard_card.dart';
import 'package:flutter/material.dart';


class InstitutionDashboard extends StatelessWidget {

  const InstitutionDashboard({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text("Institution Dashboard"),

        backgroundColor: Colors.blue,

      ),

      body: Padding(

        padding: const EdgeInsets.all(15),

        child: GridView.count(

          crossAxisCount: 2,

          crossAxisSpacing: 15,

          mainAxisSpacing: 15,

          children: [

            DashboardCard(

              icon: Icons.school,

              title: "Students",

              onTap: () {},

            ),

            DashboardCard(

              icon: Icons.person,

              title: "Teachers",

              onTap: () {},

            ),

            DashboardCard(

              icon: Icons.people,

              title: "Parents",

              onTap: () {},

            ),

            DashboardCard(

              icon: Icons.book,

              title: "Courses",

              onTap: () {},

            ),

            DashboardCard(

              icon: Icons.calendar_month,

              title: "Attendance",

              onTap: () {},

            ),

            DashboardCard(

              icon: Icons.logout,

              title: "Logout",

              onTap: () {

                Navigator.pop(context);

              },

            ),

          ],

        ),

      ),

    );

  }

}