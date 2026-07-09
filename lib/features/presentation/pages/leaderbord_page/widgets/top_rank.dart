import 'package:flutter/material.dart';

class TopRank extends StatelessWidget {
  final String name;
  final String points;
  final int rank;
  final double avatarRadius;
  final Color borderColor;
  final Color badgeColor;

  const TopRank({
    super.key,
    required this.name,
    required this.points,
    required this.rank,
    required this.avatarRadius,
    required this.borderColor,
    required this.badgeColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomCenter,
          children: [
            CircleAvatar(
              radius: avatarRadius + 4,
              backgroundColor: borderColor,
              child: CircleAvatar(
                radius: avatarRadius,
              ),
            ),

            Positioned(
              bottom: -2,
              child: CircleAvatar(
                radius: 14,
                backgroundColor: badgeColor,
                child: Text(
                  "$rank",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            )
          ],
        ),

         SizedBox(height: 8),

        Text(
          name,
          style:  TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

         SizedBox(height: 3),

        Text(
          points,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: borderColor,
          ),
        ),
      ],
    );
  }
}