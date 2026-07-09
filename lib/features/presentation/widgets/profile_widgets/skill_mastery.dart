import 'package:flutter/material.dart';

class SkillProgress extends StatelessWidget {
  final String title;
  final double progress;

  const SkillProgress({
    super.key,
    required this.title,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            Text(
              "${(progress * 100).toInt()}%",
              style:  TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0B3D91),
              ),
            ),
          ],
        ),

         SizedBox(height: 10),

        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 12,
            backgroundColor: Color(0xFFDCE5FF),
            valueColor: AlwaysStoppedAnimation(
              Color(0xFF0B3D91),
            ),
          ),
        ),
      ],
    );
  }
}