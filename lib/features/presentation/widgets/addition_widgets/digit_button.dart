import 'package:flutter/material.dart';

class DigitButton extends StatelessWidget {
  final int digit;
  final bool isSelected;
  final VoidCallback onTap;

  const DigitButton({
    super.key,
    required this.digit,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 92,
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected
              ? Color(0xFF004AAD)
              : Color(0xFFE7EAEE),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Colors.black12,
          ),
        ),
        child: Text(
          "$digit DIGIT",
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
      ),
    );
  }
}