import 'package:flutter/material.dart';

class CategoryCard extends StatelessWidget {
  final String title;
  final String modules;
  final Color color;

  const CategoryCard({
    super.key,
    required this.title,
    required this.modules,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            modules,
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}