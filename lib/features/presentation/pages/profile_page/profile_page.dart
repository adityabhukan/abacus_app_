
import 'package:abacus_app11/features/presentation/pages/levels/level_page.dart';
import 'package:abacus_app11/features/presentation/pages/profile_page/change_password_page.dart';
import 'package:abacus_app11/features/presentation/pages/profile_page/edit_profile_page.dart';
import 'package:abacus_app11/features/presentation/pages/profile_page/viewmodel/profile_viewmodel.dart';
import 'package:flutter/material.dart';

import '../home_page/home_page.dart';

import '../home_page/widgets/achievement_card.dart';
import '../leaderbord_page/leaderboard_page.dart';
import '../test_page/test_page.dart';
import 'widgets/build_tile.dart';
import 'widgets/skill_mastery.dart';
import 'widgets/stat_card.dart';
import 'package:provider/provider.dart';
import '../login_page/login_page.dart';
import '../login_page/viewmodel/login_viewmodel.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {

   @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProfileViewModel>().getProfile();
    });
  }
  
  @override
  Widget build(BuildContext context) {
    final profileVM = context.watch<ProfileViewModel>();

    if (profileVM.errorMessage.isNotEmpty) {
  return Scaffold(
    appBar: AppBar(
      title: const Text("Profile"),
    ),
    body: Center(
      child: Text(profileVM.errorMessage),
    ),
  );
}

    return Scaffold(
      bottomNavigationBar: NavigationBar(
  selectedIndex: 3,
  onDestinationSelected: (index) {
    if (index == 0) {
      Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => HomePage(userName: null,),),
      );}
    if (index == 1) {
      Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => TestsHub(),),
      );}
    
    if (index == 2) {
      Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => LeaderboardPage(),),
      );}
  },
  destinations: [
          NavigationDestination(icon: Icon(Icons.home_outlined),label: "Home",
          ),
          NavigationDestination(
            icon: Icon(Icons.calculate_outlined),
            label: "Tests",
          ),
          
          NavigationDestination(
            icon: Icon(Icons.bar_chart),
            label: "Leaderboard",
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: "Profile",
          ),
        ],
      ),

      body: profileVM.isLoading
    ? const Center(
        child: CircularProgressIndicator(),
      )
    : SafeArea(
        child: SingleChildScrollView(
          padding:  EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                   Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "My Profile",
                          style: TextStyle(
                            color: Color(0xFF004AAD),
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.notifications_none),
                  ),
                  CircleAvatar(
                    radius: 24,
                  ),
                ],
              ),  
SizedBox(height: 20,),

              Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            top: -12,
            right: -12,
            child: Icon(
              Icons.calculate_rounded,
              size: 85,
              color: Colors.grey.withValues(alpha: 0.15),
            ),
          ),

          Column(
            children: [
              Stack(
                children: [
                  Container(
                    padding:  EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Color(0xFF004AAD),
                        width: 3,
                      ),
                    ),
                    child: CircleAvatar(
  radius: 42,
  backgroundImage: profileVM.profile!.avatarUrl.isNotEmpty
      ? NetworkImage(profileVM.profile!.avatarUrl)
      : null,
  child: profileVM.profile!.avatarUrl.isEmpty
      ? const Icon(Icons.person)
      : null,
),
                  ),

                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Color(0xFFFF9D4D),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white,
                          width: 2,
                        ),
                      ),
                      child: GestureDetector(
  onTap: () {
    final profile = profileVM.profile;

    if (profile == null) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EditProfilePage(
          firstName: profile.firstName,
          lastName: profile.lastName,
          displayName: profile.displayName,
        ),
      ),
    );
  },
  child: Container(
    padding: const EdgeInsets.all(8),
    decoration: BoxDecoration(
      color: const Color(0xFFFF9D4D),
      shape: BoxShape.circle,
      border: Border.all(
        color: Colors.white,
        width: 2,
      ),
    ),
    child: const Icon(
      Icons.edit,
      size: 16,
      color: Colors.black87,
    ),
  ),
)
                    ),
                  ),
                ],
              ),

               SizedBox(height: 18),

               Text(
  profileVM.profile?.displayName.isNotEmpty == true
      ? profileVM.profile!.displayName
      : "${profileVM.profile?.firstName ?? ""} ${profileVM.profile?.lastName ?? ""}",
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                ),
              ),

               SizedBox(height: 10),

              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Color(0xFF004AAD),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.workspace_premium,
                      color: Colors.white,
                      size: 16,
                    ),
                    SizedBox(width: 6),
                    Text(
  profileVM.profile?.roles.isNotEmpty == true
      ? profileVM.profile!.roles.first.toUpperCase()
      : "Student",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

               SizedBox(height: 12),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.local_fire_department,
                    size: 18,
                    color: Colors.black54,
                  ),
                  SizedBox(width: 6),
                  Text(
                    "5 Day Streak",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),

               SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF004AAD),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    "Practice Now",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        
        ],
         ),
         
          ),
          SizedBox(height: 20,),
          StatCard(
            icon: Icons.star,
            title: "Total XP",
            value: "12,400",
            iconBgColor:  Color(0xFFDCE5FF),
            iconColor:  Color(0xFF0B3D91),
            bottomBorderColor:  Color(0xFF0B3D91),
          ),

          StatCard(
            icon: Icons.emoji_events,
            title: "Global Rank",
            value: "#24",
            iconBgColor:  Color(0xFFFFDDCC),
            iconColor:  Color(0xFFA54A00),
            bottomBorderColor:  Color(0xFFFF8A3D),
          ),

          StatCard(
            icon: Icons.assignment,
            title: "Total Tests",
            value: "100",
            iconBgColor:  Color(0xFFFFE17A),
            iconColor:  Color(0xFF7A6500),
            bottomBorderColor:  Color(0xFF7A6500),
          ),

          SizedBox(height: 12),

               Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                "Achievements",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "View Badges",
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                ),
              ),
                ],
               ),
              SizedBox(height: 15),
             Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  AchievementCard(
                    title: "First Test",
                    color: Colors.amber,
                  ),
                  AchievementCard(
                    title: "Perfect 10",
                    color: Colors.blueGrey,
                  ),
                  AchievementCard(
                    title: "Streak King",
                    color: Colors.brown,
                  ),
                ],
              ),

          SizedBox(height: 20,),
              Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: const Color(0xFFD8DDE8),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Skill Mastery",
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 25),

          SkillProgress(
            title: "Addition",
            progress: 0.95,
          ),

          SizedBox(height: 22),

          SkillProgress(
            title: "Subtraction",
            progress: 0.80,
          ),

          SizedBox(height: 22),

          SkillProgress(
            title: "Multiplication",
            progress: 0.65,
          ),

          SizedBox(height: 22),

          SkillProgress(
            title: "Division",
            progress: 0.40,
          ),
        ],
      ),
    ),

           SizedBox(height: 20,),
         Container(
          width: double.infinity,
          padding: EdgeInsets.all(18),
          decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.15),
              blurRadius: 8,
              offset:  Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Account Settings",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

          SizedBox(height: 18),

      BuildTile(
        icon: Icons.manage_accounts_outlined,
        title: "Account Settings",
        iconColor:  Color(0xFF004AAD),
        onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => const ChangePasswordPage(),
    ),
  );
},
      ),

       SizedBox(height: 20),

      BuildTile(
        icon: Icons.subscriptions_outlined,
        title: "Subscription Plan",
        subtitle: "Pro Member",
        iconColor: const Color(0xFF004AAD),
        subtitleColor: Colors.orange,
        onTap: () {
          // Navigate to Subscription Page
        },
      ),

       SizedBox(height: 20),

      BuildTile(
        icon: Icons.notifications_none_outlined,
        title: "Notifications",
        iconColor:  Color(0xFF004AAD),
        onTap: () {
          Navigator.push(
  context,
  MaterialPageRoute(
    builder: (_) => const LevelsPage(),
  ),
);
        },
      ),

       SizedBox(height: 20),

      BuildTile(
        icon: Icons.logout_outlined,
        title: "Logout",
        iconColor: Colors.red,
        textColor: Colors.red,
        arrowColor: Colors.red,
        onTap: () async {
  final confirm = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text("Logout"),
      content: const Text("Are you sure you want to logout?"),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text("Cancel"),
        ),
        ElevatedButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text("Logout"),
        ),
      ],
    ),
  );

  if (confirm != true) return;

  final vm = context.read<LoginViewModel>();

  await vm.logout();

  if (!mounted) return;

  Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(
      builder: (_) => const LoginPage(),
    ),
    (route) => false,
  );
},
      ),
    ],
  ),
),
          
          ],
          
          ),
         
        ),
      ),
    );
  }
}
