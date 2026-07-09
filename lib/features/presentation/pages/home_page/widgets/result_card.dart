import 'package:flutter/material.dart';

class ResultCard extends StatelessWidget {
  final String title;
  final String score;
  final String correct;
  final IconData icon;

  const ResultCard({
    super.key,
    required this.title,
    required this.score,
    required this.correct,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin:  EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.green.withValues(alpha: 0.1),
          child: Icon(
            icon,
            color: Colors.green,
          ),
        ),
        title: Text(title),
        subtitle: Text(correct),
        trailing: Text(
          score,
          style:  TextStyle(
            fontSize: 20,
            color: Colors.green,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}