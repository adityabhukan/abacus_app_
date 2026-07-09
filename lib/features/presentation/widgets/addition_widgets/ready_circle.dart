import 'package:flutter/material.dart';

class ReadyCircle extends StatelessWidget {
  final int currentRow;
  final int totalRows;

  const ReadyCircle({
    super.key,
    required this.currentRow,
    required this.totalRows,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 200,
        height: 200,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color:  const Color.fromARGB(255, 207, 206, 206),
          border: Border.all(
            color: const Color.fromARGB(255, 220, 219, 219),
            width: 10,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "???",
              style: TextStyle(
                fontSize: 65,
                color: Color(0xFF004AAD),
                fontWeight: FontWeight.w900,
              ),
            ),
             Text(
              "DONE!",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 100, 100, 100),
              ),
            ),
          ],
        ),
      ),
    );
  }
}