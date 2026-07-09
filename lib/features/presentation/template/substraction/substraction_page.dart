
import 'package:flutter/material.dart';

import '../../widgets/addition_widgets/complexity_card.dart';
import 'test_screen/substraction_test.dart';

class SubstractionPage extends StatefulWidget {
  const SubstractionPage({super.key});

  @override
  State<SubstractionPage> createState() => _SubstractionPageState();
}

class _SubstractionPageState extends State<SubstractionPage> {

double rows = 10;
double speed = 15;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(16),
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
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                          SizedBox(width: 70),
                          const Text(
              "Substraction",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Color(0xFF003366),
              ),
            ),
                      ],
                ),

                  SizedBox(height: 8,),
                
               

               Text(
              "Customize your practice session to maximize your mental math speed.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[600], fontSize: 16),
            ),
               

            SizedBox(height: 15,),
            Column(
              children:[
              ComplexityCard(),
            ],
          ),

          SizedBox(height: 15,),
          Container(
  width: double.infinity,
  padding: EdgeInsets.all(20),
  decoration: BoxDecoration(
    color:  Color(0xFFF7F7F7),
    borderRadius: BorderRadius.circular(28),
  ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // Title & Current Value
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
           Text(
            "ROWS",
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Color(0xFF6B7A99),
              letterSpacing: 1,
            ),
          ),
          Text(
            "$rows",
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: Color(0xFF004AAD),
            ),
          ),
        ],
      ),

       SizedBox(height: 10),

      SliderTheme(
        data: SliderTheme.of(context).copyWith(
          activeTrackColor: Color(0xFF004AAD),
          inactiveTrackColor: Colors.grey.shade300,
          thumbColor: Color(0xFF004AAD),
          overlayColor: Color(0x33004AAD),
          trackHeight: 5,
          thumbShape:  RoundSliderThumbShape(
            enabledThumbRadius: 7,
          ),
        ),
        child: Slider(
          value: rows.toDouble(),
          min: 5,
          max: 100,
          divisions: (50 - 5) ~/ 5, // 9 divisions
          onChanged: (value) {
            setState(() {
              rows = (value / 5).round() * 5;
            });
          },
        ),
      ),

       Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "5",
            style: TextStyle(
              color: Colors.grey,
            ),
          ),
          Text(
            "100",
            style: TextStyle(
              color: Colors.grey,
            ),
          ),
        ],
      ),
    ],
  ),
),

        SizedBox(height: 15,),
      Container(
  width: double.infinity,
  padding: EdgeInsets.all(20),
  decoration: BoxDecoration(
    color: Color(0xFFF7F7F7),
    borderRadius: BorderRadius.circular(28),
  ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // Title & Current Value
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
           Text(
            "SPEED (INTERVAL)",
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Color(0xFF6B7A99),
              letterSpacing: 1,
            ),
          ),
          Text(
            "$speed s",
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: Color(0xFF004AAD),
            ),
          ),
        ],
      ),

       SizedBox(height: 10),

      SliderTheme(
        data: SliderTheme.of(context).copyWith(
          activeTrackColor:  Color(0xFF004AAD),
          inactiveTrackColor: Colors.grey.shade300,
          thumbColor:  Color(0xFF004AAD),
          overlayColor:  Color(0x33004AAD),
          trackHeight: 5,
          thumbShape: RoundSliderThumbShape(
            enabledThumbRadius: 7,
          ),
        ),
        child: Slider(
          value: speed.toDouble(),
          min: 15,
          max: 400,
          divisions: ((400 - 15) ~/ 5), // 77 divisions
          onChanged: (value) {
            setState(() {
              speed = (value / 5).round() * 5;
            });
          },
        ),
      ),

      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: const [
          Text(
            "15s",
            style: TextStyle(
              color: Colors.grey,
              fontSize: 14,
            ),
          ),
          Text(
            "400s",
            style: TextStyle(
              color: Colors.grey,
              fontSize: 14,
            ),
          ),
        ],
      ),
    ],
  ),
),

SizedBox(height: 15,),
Container(
  width: double.infinity,
  height: 70,
  decoration: BoxDecoration(
    color:  Color(0xFFB45F06),
    borderRadius: BorderRadius.circular(40),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha: 0.15),
        blurRadius: 8,
        offset:  Offset(0, 4),
      ),
    ],
  ),
  child: Material(
    color: Colors.transparent,
    child: InkWell(
      borderRadius: BorderRadius.circular(40),
      onTap: () {
        Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SubstractionTest(),
      ),
    );
      },
      child:  Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "START TEST",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
            SizedBox(width: 10),
            Icon(
              Icons.play_arrow_rounded,
              color: Colors.white,
              size: 24,
            ),
          ],
        ),
      ),
    ),
  ),
),


          ],
        ),
      ),
    )
    );
  }
}