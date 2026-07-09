import 'package:flutter/material.dart';

class MasteryCard extends StatelessWidget {
  final String title;
  final String modules;
  final double progress;
  final Color color;
  final IconData icon;

  const MasteryCard({
    super.key,
    required this.title,
    required this.modules,
    required this.progress,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 170,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border(
          top: BorderSide(
            color: color,
            width: 4,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset:  Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: color.withValues(alpha: 0.12),
            child: Icon(
              icon,
              color: color,
            ),
          ),

           SizedBox(height: 20),

          Text(
            title,
            style:  TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

           SizedBox(height: 4),

          Text(
            modules,
            style: TextStyle(
              color: Colors.grey.shade700,
              fontSize: 16,
            ),
          ),

           SizedBox(height: 18),

          Text(
            "${(progress * 100).toInt()}%",
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),

           SizedBox(height: 6),

          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: Colors.grey.shade300,
              valueColor: AlwaysStoppedAnimation(color),
            ),
          ),
        ],
      ),
    );
  }
}