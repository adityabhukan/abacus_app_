import 'package:flutter/material.dart';

class BuildTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;
  final Color iconColor;
  final Color textColor;
  final Color subtitleColor;
  final Color arrowColor;

  const BuildTile({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    required this.onTap,
    this.iconColor = Colors.black,
    this.textColor = Colors.black,
    this.subtitleColor = Colors.grey,
    this.arrowColor = Colors.black54,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 18,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Colors.grey.shade300,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: iconColor,
              size: 28,
            ),

             SizedBox(width: 16),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: textColor,
                    ),
                  ),

                  if (subtitle != null)
                    Text(
                      subtitle!,
                      style: TextStyle(
                        fontSize: 15,
                        color: subtitleColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                ],
              ),
            ),

            Icon(
              Icons.chevron_right,
              color: arrowColor,
              size: 28,
            ),
          ],
        ),
      ),
    );
  }
}