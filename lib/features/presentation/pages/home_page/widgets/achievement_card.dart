import 'package:flutter/material.dart';

class AchievementCard extends StatelessWidget {
  final String title;
  final Color color;

  const AchievementCard({
    super.key,
    required this.title,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 35,
          backgroundColor: color,
          child:  Icon(
            Icons.star,
            color: Colors.white,
            size: 35,
          ),
        ),
        SizedBox(height: 8),
        Text(title),
      ],
    );
  }
}