
import 'package:flutter/material.dart';

import '../leaderbord_page/leaderboard_page.dart';
import '../levels/level_page.dart';
import '../profile_page/profile_page.dart';
import '../test_page/test_page.dart';
import 'widgets/achievement_card.dart';
import 'widgets/category_card.dart';
import 'widgets/leaderboard_card.dart';
import 'widgets/result_card.dart';
import 'widgets/stat_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required userName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
          onDestinationSelected: (index) {
              if (index == 1) {
              Navigator.push(context,MaterialPageRoute(builder: (context) => TestsHub(),),
      );
    }
     
     if (index == 2) {
              Navigator.push(context,MaterialPageRoute(builder: (context) => LeaderboardPage(),),
      );
    }
     if (index == 3) {
              Navigator.push(context,MaterialPageRoute(builder: (context) => ProfilePage(),),
      );
    }
  },
  destinations: [
          NavigationDestination(
              icon: Icon(Icons.home_outlined), label: "Home"),
          NavigationDestination(
              icon: Icon(Icons.calculate_outlined), label: "Tests"),
          
          NavigationDestination(
              icon: Icon(Icons.bar_chart), label: "Leaderboard"),
          NavigationDestination(
              icon: Icon(Icons.person_outline), label: "Profile"),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding:  EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                   CircleAvatar(
                    radius: 24,
                
                  ),
                  SizedBox(width: 10),
                   Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Abacus Master",
                          style: TextStyle(
                            color: Color(0xFF004AAD),
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text("Level: Beginner"),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon:  Icon(Icons.notifications_none),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon:  Icon(Icons.menu),
                  ),
                ],
              ),

               SizedBox(height: 20),

               Text(
                "👋 Welcome Aditya",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
               SizedBox(height: 5),
               Text(
                "Ready to master the beads today?",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black54,
                ),
              ),
               SizedBox(height: 15),
              Container(
                padding:  EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(20),
                ),
                child:  Text(
                  '"Practice makes progress."',
                  style: TextStyle(
                    fontStyle: FontStyle.italic,
                    fontSize: 18,
                  ),
                ),
              ),
               SizedBox(height: 20),
              GridView.count(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.1,
                children:  [
                  StatCard(
                    icon: Icons.workspace_premium,
                    value: "250",
                    title: "SCORE",
                    color: Colors.blue,
                  ),
                  StatCard(
                    icon: Icons.quiz,
                    value: "15",
                    title: "TESTS",
                    color: Colors.orange,
                  ),
                  StatCard(
                    icon: Icons.track_changes,
                    value: "92%",
                    title: "ACCURACY",
                    color: Colors.amber,
                  ),
                  StatCard(
                    icon: Icons.local_fire_department,
                    value: "5",
                    title: "STREAK",
                    color: Colors.deepOrange,
                  ),
                ],
              ),

               SizedBox(height: 15),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children:  [
                  Text(
                    "Practice Categories",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "See All",
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
               SizedBox(height: 15),
              SizedBox(
                height: 130,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children:  [
                    CategoryCard(
                      title: "Addition",
                      modules: "12 Modules",
                      color: Colors.blue,
                      
                    ),
                    SizedBox(width: 15),
                    CategoryCard(
                      title: "Subtraction",
                      modules: "8 Modules",
                      color: Colors.orange,
                    ),
                    SizedBox(width: 15),
                    CategoryCard(
                      title: "Multiplication",
                      modules: "10 Modules",
                      color: Colors.green,
                    ),
                    SizedBox(width: 15,),
                    CategoryCard(
                      title: "Division",
                      modules: "15 Modules",
                      color: Colors.amber,
                    ),
                  ],
                ),
              ),
               SizedBox(height: 25),
              Container(
                padding:  EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color:  Color(0xffFBE8DB),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.orange),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding:  EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.brown,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child:  Text(
                        "DAILY CHALLENGE",
                        style: TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    ),
                     SizedBox(height: 12),
                     Text(
                      "20 Questions in 2 Minutes",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                     SizedBox(height: 10),
                     Text(
                      "Test your speed and accuracy against the clock.",
                      style: TextStyle(fontSize: 16),
                    ),
                     SizedBox(height: 18),
                    SizedBox(
                      width: double.infinity,
                      height: 45,
                      child: ElevatedButton(
                        onPressed: () {
          Navigator.push(
  context,
  MaterialPageRoute(
    builder: (_) => const LevelsPage(),
  ),
);
        },
                        child:  Text("Start Challenge"),
                      ),
                    )
                  ],
                ),
              ),
               SizedBox(height: 20),
               Container(
  padding: EdgeInsets.all(20),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(24),
    boxShadow: [
      BoxShadow(
        color: Colors.black12,
        blurRadius: 10,
        offset: Offset(0, 4),
      ),
    ],
  ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Icon(
            Icons.school,
            color: Color(0xFF004AAD),
          ),
          SizedBox(width: 8),
          Text(
            "Learning Path",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),

      SizedBox(height: 15),

      ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: LinearProgressIndicator(
          value: 0.50,
          minHeight: 12,
          backgroundColor: Color(0xFFE5E7EB),
          valueColor: AlwaysStoppedAnimation(
            Color(0xFF004AAD),
          ),
        ),
      ),

      SizedBox(height: 10),

      Text(
        "50% Completed • Intermediate Level",
        style: TextStyle(
          color: Colors.grey,
          fontWeight: FontWeight.w500,
        ),
      ),
    ],
  ),
),
               SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                   Text(
                "Recent Results",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "View History",
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                ),
              ),
                ],
              ),

               SizedBox(height: 15),

               ResultCard(
                icon: Icons.add,
                title: "Addition - Basic",
                score: "95%",
                correct: "18/20 Correct",
              ),

               ResultCard(
                icon: Icons.stream,
                title: "Daily Challenge",
                score: "80%",
                correct: "16/20 Correct",
              ),

               ResultCard(
                icon: Icons.stop,
                title: "Subtraction - Level 2",
                score: "100%",
                correct: "10/10 Correct",
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                   Text(
                " Leaderboard",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "Full Rank",
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                ),
              ),
                ],
              ),

               SizedBox(height: 15),

               Container(
      padding:  EdgeInsets.all(12),
      decoration: BoxDecoration(
        color:  Color(0xFFF2F2F2),
        borderRadius: BorderRadius.circular(24),
      ),
      child:  Column(
        children: [
          LeaderboardTile(
            rank: 1,
            name: "Aarav Patel",
            score: "4,820",
            rankColor: Color(0xFFE0A800),
            imageUrl: "",
          ),
          SizedBox(height: 8),
          LeaderboardTile(
            rank: 2,
            name: "Aditi Verma",
            score: "4,650",
            rankColor: Color(0xFF8A9AAF),
            imageUrl: "",
          ),
          SizedBox(height: 8),
          LeaderboardTile(
            rank: 3,
            name: "You (Aditya)",
            score: "4,100",
            rankColor: Color(0xFFD97706),
            imageUrl: "",
          ),
        ],
      ),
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
            ],
          ),
        ),
      ),
    );
  }
}