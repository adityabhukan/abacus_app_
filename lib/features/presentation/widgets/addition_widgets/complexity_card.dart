import 'package:flutter/material.dart';
import 'digit_button.dart';

class ComplexityCard extends StatefulWidget {
  const ComplexityCard({super.key});

  @override
  State<ComplexityCard> createState() => _ComplexityCardState();
}

class _ComplexityCardState extends State<ComplexityCard> {
  int selectedDigit = 1;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding:  EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Color.fromARGB(255, 241, 241, 245),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           Text(
            "COMPLEXITY (DIGITS)",
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Color(0xFF6A7B95),
              letterSpacing: 1,
            ),
          ),

           SizedBox(height: 18),

          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: List.generate(
              5,
              (index) => DigitButton(
                digit: index + 1,
                isSelected: selectedDigit == index + 1,
                onTap: () {
                  setState(() {
                    selectedDigit = index + 1;
                  });
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}