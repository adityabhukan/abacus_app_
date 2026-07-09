
import 'package:flutter/material.dart';

import '../../template/addition/addition_page.dart';
import '../../template/division/division_page.dart';
import '../../template/multiplication/multiplication_page.dart';
import '../../template/substraction/substraction_page.dart';
import '../home_page/home_page.dart';
import '../leaderbord_page/leaderboard_page.dart';
import '../profile_page/profile_page.dart';
import 'widgets/activity_card.dart';
import 'widgets/mastery_card.dart';

class TestsHub extends StatefulWidget {
   const TestsHub({super.key});

  @override
  State<TestsHub> createState() => _TestsHubState();
}

class _TestsHubState extends State<TestsHub> {
  get user => null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: NavigationBar(
  selectedIndex: 1,
  onDestinationSelected: (index) {
    if (index == 0) {
      Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => HomePage( userName: user["firstName"],),),
      );}
    
    if (index == 2) {
      Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => LeaderboardPage(),),
      );}
    if (index == 3) {
      Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => ProfilePage()),
      );
    }
  },
  destinations: [
          NavigationDestination(icon: Icon(Icons.home_outlined),label: "Home",
          ),
          
          NavigationDestination(
            icon: Icon(Icons.history),
            label: "History",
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
                      ],
                    ),
                  ),

                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.notifications_none),
                  ),
                ],
              ),
              SizedBox(height: 15,),
      //         Container(
      //           height: 52,
      //           decoration: BoxDecoration(
      //           color: Colors.white,
      //           borderRadius: BorderRadius.circular(35),
      //           boxShadow: [
      //         BoxShadow(
      //           color: Colors.black12,
      //           blurRadius: 10,
                
      //         ),
      //       ],
      //     ),
      //       child: TextField(
      //         decoration: InputDecoration(
      //         hintText: "Search modules, levels or skills...",
      //         prefixIcon: Icon(Icons.search),
      //         border: InputBorder.none,
      //         contentPadding: EdgeInsets.symmetric(vertical: 15,),
      //      ),
      //     ),
      //   ),
      //   SizedBox(height: 15,), 
      //   SizedBox(
      //      height: 50,
      //     child: ListView(
      //     scrollDirection: Axis.horizontal,
      //     children: [
      // Container(
      //   padding:  EdgeInsets.symmetric(
      //     horizontal: 28,
      //     vertical: 12,
      //   ),
      //   decoration: BoxDecoration(
      //     color:  Color(0xFF004AAD),
      //     borderRadius: BorderRadius.circular(25),
      //   ),
      //   child:  Text(
      //     "All",
      //     style: TextStyle(
      //       color: Colors.white,
      //       fontSize: 16,
      //       fontWeight: FontWeight.w600,
      //     ),
      //   ),
      // ),
      //  SizedBox(width: 12),
      // Container(
      //   padding:  EdgeInsets.symmetric(
      //     horizontal: 28,
      //     vertical: 12,
      //   ),
      //   decoration: BoxDecoration(
      //     color:  Color(0xFFF1F2F6),
      //     borderRadius: BorderRadius.circular(25),
      //   ),
      //   child:  Text(
      //     "Addition",
      //     style: TextStyle(
      //       color: Colors.black54,
      //       fontSize: 16,
      //       fontWeight: FontWeight.w500,
      //     ),
      //   ),
      // ),
      //  SizedBox(width: 12),
      // Container(
      //   padding:  EdgeInsets.symmetric(
      //     horizontal: 28,
      //     vertical: 12,
      //   ),
      //   decoration: BoxDecoration(
      //     color:  Color(0xFFF1F2F6),
      //     borderRadius: BorderRadius.circular(25),
      //   ),
      //   child:  Text(
      //     "Subtraction",
      //     style: TextStyle(
      //       color: Colors.black54,
      //       fontSize: 16,
      //       fontWeight: FontWeight.w500,
      //     ),
      //   ),
      // ),
      // SizedBox(width: 12),
      // Container(
      //   padding:  EdgeInsets.symmetric(
      //     horizontal: 28,
      //     vertical: 12,
      //   ),
      //   decoration: BoxDecoration(
      //     color:  Color(0xFFF1F2F6),
      //     borderRadius: BorderRadius.circular(25),
      //   ),
      //   child:  Text(
      //     "Multiplication",
      //     style: TextStyle(
      //       color: Colors.black54,
      //       fontSize: 16,
      //       fontWeight: FontWeight.w600,
      //     ),
      //   ),
      // ),
//       SizedBox(width: 12),
//       Container(
//         padding:  EdgeInsets.symmetric(
//           horizontal: 28,
//           vertical: 12,
//         ),
//         decoration: BoxDecoration(
//           color:  Color(0xFFF1F2F6),
//           borderRadius: BorderRadius.circular(25),
//         ),
//         child:  Text(
//           "Division",
//           style: TextStyle(
//             color: Colors.black54,
//             fontSize: 16,
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//       ),
//     ],
//   ),
// ),
// SizedBox(height: 15,),
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children:  [
    Text(
      "Daily Recommended",
      style: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
    ),
    Text(
      "Reset in 4h",
      style: TextStyle(
        color: Color(0xFF0D4DB8),
        fontWeight: FontWeight.w600,
      ),
    ),
  ],
),
SizedBox(height: 10,),
Container(
  width: double.infinity,
  padding:  EdgeInsets.all(24),
  decoration: BoxDecoration(
    color:  Color(0xFF0D4DB8),
    borderRadius: BorderRadius.circular(30),
    boxShadow: [
      BoxShadow(
        color: Colors.blue.withValues(alpha: 0.3),
        blurRadius: 10,
        offset:  Offset(0, 6),
      ),
    ],
  ),
  child: Stack(
    children: [
      Positioned(
        right: 0,
        top: 0,
        child: Transform.rotate(
          angle: 0.15,
          child: Icon(
            Icons.calculate_rounded,
            size: 110,
            color: Colors.white.withValues(alpha: 0.08),
          ),
        ),
      ),

      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding:  EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color:  Color(0xFFFF9D4D),
                  borderRadius: BorderRadius.circular(20),
                ),
                child:  Text(
                  "CHALLENGE",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    letterSpacing: 1,
                  ),
                ),
              ),

               SizedBox(width: 12),

               Row(
                children: [
                  Icon(
                    Icons.bolt,
                    size: 16,
                    color: Color(0xFF7FC8FF),
                  ),
                  SizedBox(width: 4),
                  Text(
                    "x2 XP",
                    style: TextStyle(
                      color: Color(0xFF7FC8FF),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),

           SizedBox(height: 18),

           Text(
            "Flash Anzan Sprint",
            style: TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),

           SizedBox(height: 10),

          Text(
            "Mental math visualization at 0.5s intervals.",
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.65),
              fontSize: 18,
            ),
          ),

           SizedBox(height: 24),

          SizedBox(
            height: 45,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor:  Color(0xFFFF9D4D),
                foregroundColor: Colors.brown,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                padding:  EdgeInsets.symmetric(
                  horizontal: 30,
                ),
              ),
              child:  Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Start Sprint",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: 10),
                  Icon(Icons.play_arrow),
                ],
              ),
            ),
          ),
        ],
      ),
    ],
  ),
),

SizedBox(height: 20,),

Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    const Text(
      "Mastery Paths",
      style: TextStyle(
        fontSize: 25,
        fontWeight: FontWeight.bold,
      ),
    ),

     SizedBox(height: 20),

    SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          GestureDetector(
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AdditionPage(),
      ),
    );
  },
  child: MasteryCard(
    title: "Addition",
    modules: "12 Modules",
    progress: 0.75,
    color: const Color(0xFF004AAD),
    icon: Icons.add,
  ),
),

           SizedBox(width: 16),

            GestureDetector(
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SubstractionPage(),
      ),
    );
  },
  child: MasteryCard(
            title: "Subtraction",
            modules: "8 Modules",
            progress: 0.40,
            color:  Color(0xFF8A7A00),
            icon: Icons.remove,
          ),
),
          SizedBox(width: 16),

          GestureDetector(
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const MultiplicationConfigScreen(),
      ),
    );
  },
  child: MasteryCard(
            title: "Multiplication",
            modules: "12 Modules",
            progress: 0.50,
            color:  Color.fromARGB(255, 9, 86, 0),
            icon: Icons.close,
          ),
),

        

           SizedBox(width: 16),


            GestureDetector(
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const DivisionCustomConfigScreen(),
      ),
    );
  },
  child: MasteryCard(
            title: "Division",
            modules: "12 Modules",
            progress: 0.90,
            color:  Color(0xFFFF9D4D),
            icon: Icons.horizontal_rule,
          ),
),

          
        ],
      ),
    ),
  ],
),

SizedBox(height: 20,),

Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
     Text(
      "Recent Activity",
      style: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
      ),
    ),

     SizedBox(height: 16),

    Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset:  Offset(0, 4),
          ),
        ],
      ),
      child:  Column(
        children: [
          ActivityCard(
            title: "Base-10 Basics",
            time: "2 hours ago",
            percentage: "98%",
            status: "PERFECT STREAK",
            dotColor: Colors.green,
          ),

          ActivityCard(
            title: "Triple Addition",
            time: "Yesterday",
            percentage: "82%",
            status: "SILVER RANK",
            dotColor: Color(0xFF8A7A00),
          ),

          ActivityCard(
            title: "Quick Subtraction",
            time: "2 days ago",
            percentage: "75%",
            status: "PASS",
            dotColor: Color(0xFFD97706),
          ),
        ],
      ),
    ),
  ],
)

            ],
          ),
        ),
      )
    );
  }
}

