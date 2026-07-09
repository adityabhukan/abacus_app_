import 'package:flutter/material.dart';

class LeaderboardTile extends StatelessWidget {
  final int rank;
  final String name;
  final String score;
  final Color rankColor;
  final String imageUrl;

  const LeaderboardTile({
    super.key,
    required this.rank,
    required this.name,
    required this.score,
    required this.rankColor,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 58,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 58,
            decoration: BoxDecoration(
              border: Border(
                left: BorderSide(
                  color: rankColor,
                  width: 4,
                ),
              ),
            ),
            alignment: Alignment.center,
            child: Text(
              rank.toString(),
              style: TextStyle(
                color: rankColor,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          CircleAvatar(
            radius: 16,
            // backgroundImage: NetworkImage(imageUrl),
          ),

           SizedBox(width: 12),

          Expanded(
            child: Text(
              name,
              style:  TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          Text(
            score,
            style: TextStyle(
              color: rankColor,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),

           SizedBox(width: 16),
        ],
      ),
    );
  }
}