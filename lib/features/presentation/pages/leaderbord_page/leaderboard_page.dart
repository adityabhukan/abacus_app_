
import 'package:flutter/material.dart';

import '../home_page/home_page.dart';
import '../profile_page/profile_page.dart';
import '../test_page/test_page.dart';
import 'widgets/top_rank.dart';

class LeaderboardPage extends StatefulWidget {
  const LeaderboardPage({super.key});

  @override
  State<LeaderboardPage> createState() => _LeaderboardPageState();
}

class _LeaderboardPageState extends State<LeaderboardPage> {

   int selectedIndex = 0;

  final List<String> tabs = [
    "Global",
    "School",
    "Friends",
  ];
  
  get user => null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: NavigationBar(
  selectedIndex: 2,
  onDestinationSelected: (index) {
    if (index == 0) {
      Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => HomePage( userName: user["firstName"],),),
      );}
    if (index == 1) {
      Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => TestsHub(),),
      );}
    
    if (index == 3) {
      Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => ProfilePage(),),
      );
    }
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
                          "Leaderboard",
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

                SizedBox(height: 20,),
               Container(
                height: 58,
                decoration: BoxDecoration(
                color:  Color(0xFFF2F3F7),
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.06),
                blurRadius: 8,
                offset:  Offset(0, 2),
              ),
            ],
          ),
            child: Row(
            children: List.generate(
              tabs.length,
              (index) => Expanded(
                child: GestureDetector(
                onTap: () {
                setState(() {
                  selectedIndex = index;
                });
              },
              child: AnimatedContainer(
                duration:  Duration(milliseconds: 250),
                margin:  EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: selectedIndex == index
                      ?  Color(0xFF004AAD)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Center(
                  child: Text(
                    tabs[index],
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: selectedIndex == index
                          ? Colors.white
                          : Colors.black87,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    ),

    SizedBox(height: 10,),

         FittedBox(
          child: Row(
            children: [
              Container(
      padding: EdgeInsets.symmetric(
        vertical: 20,
        horizontal: 18,
      ),
      decoration: BoxDecoration(
        color:  Color(0xffF4F7FF),
        borderRadius: BorderRadius.circular(35),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
               TopRank(
                name: " Leo.",
                points: "5,000 pts",
                rank: 2,
                avatarRadius: 30,
                borderColor: Colors.grey,
                badgeColor: Colors.grey,
              ),

               SizedBox(height: 15),

              Container(
                width: 90,
                height: 120,
                decoration:  BoxDecoration(
                  color: Color(0xffECECEC),
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(30),
                  ),
                ),
              )
            ],
          ),
          Column(
            children: [
               TopRank(
                name: "Aditya.",
                points: "6,000 pts",
                rank: 1,
                avatarRadius: 48,
                borderColor: Color(0xffE0B500),
                badgeColor: Color(0xffE0B500),
              ),

               SizedBox(height: 15),

              Container(
                width: 115,
                height: 205,
                decoration:  BoxDecoration(
                  color: Color(0xffFFE37A),
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(40),
                  ),
                ),
              )
            ],
          ),

          // Third
          Column(
            children: [
               TopRank(
                name: "Sarah.",
                points: "4,000 pts",
                rank: 3,
                avatarRadius: 30,
                borderColor: Color(0xffD07A28),
                badgeColor: Color(0xffD07A28),
              ),

               SizedBox(height: 15),

              Container(
                width: 90,
                height: 100,
                decoration: BoxDecoration(
                  color: Color(0xffE8DED0),
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(30),
                  ),
                ),
              )
            ],
          ),
        ],
      ),
    ),
            ],
          ),
         ),

           SizedBox(height: 20),

          SizedBox(
             height: 500,
              child: Stack(
             children: [
            ListView.builder(
              padding: EdgeInsets.only(top: 90),
              itemCount: 20,
              itemBuilder: (context, index) {
                return Container(
                  margin:  EdgeInsets.symmetric(
                   horizontal: 8,
                    vertical: 8,
              ),
              padding:  EdgeInsets.all(16),
              decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: .05),
                  blurRadius: 8,
                ),
              ],
            ),
            child: Row(
              children: [
                Text(
                  "${index + 4}",
                  style:  TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                 SizedBox(width: 15),

                 CircleAvatar(
                  radius: 24,
                  child: Icon(Icons.person),
                ),

                 SizedBox(width: 15),

                 Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Marcus Aurelius",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      Text(
                        "Level 8 Grandmaster",
                        style: TextStyle(
                          color: Color(0xFF004AAD),
                        ),
                      ),
                    ],
                  ),
                ),

               Text(
                  "5,100",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.orange,
                  ),
                ),
              ],
            ),
          );
        },
      ),
      Positioned(
        top: 10,
        left: 0,
        right: 0,
        child: Container(
          height: 151,
          margin:  EdgeInsets.symmetric(horizontal: 12),
          padding:  EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color:  Color(0xFF004AAD),
            borderRadius: BorderRadius.circular(35),
            border: Border.all(
              color: Colors.white,
            ),
          ),
          child: Row(
            children: [
              Container(
                padding:  EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(15),
                ),
                child:  Text(
                  "#42",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

               SizedBox(width: 18),

               Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Aditya (You)",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      "LEVEL 5 APPRENTICE",
                      style: TextStyle(
                        color: Colors.white70,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

               Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    "4,100",
                    style: TextStyle(
                      color: Colors.amber,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "Total Points",
                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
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