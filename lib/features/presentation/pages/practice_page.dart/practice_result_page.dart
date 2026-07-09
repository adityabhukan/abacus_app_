import 'package:flutter/material.dart';
import '../../../domain/entities/practice_result_entity.dart';

class PracticeResultPage extends StatelessWidget {
  final PracticeResult result;

  const PracticeResultPage({
    super.key,
    required this.result,
  });

  String _formatDuration(int ms) {
    final duration = Duration(milliseconds: ms);

    final minutes =
        duration.inMinutes.toString().padLeft(2, '0');

    final seconds =
        (duration.inSeconds % 60)
            .toString()
            .padLeft(2, '0');

    return "$minutes:$seconds";
  }

  Widget _buildTile(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(.15),
          child: Icon(icon, color: color),
        ),
        title: Text(title),
        trailing: Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 17,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final completedAt =
        result.completedAt != null
            ? result.completedAt.toString()
            : "-";

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text("Practice Result"),
      ),

       
      body: SafeArea(
  child: SingleChildScrollView(
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 15),

        const Icon(
          Icons.emoji_events,
          size: 80,
          color: Colors.amber,
        ),

        const SizedBox(height: 10),

        Text(
          "Score : ${result.score}",
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),

        Text(
          "${result.accuracy.toStringAsFixed(1)}%",
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 22,
            color: Colors.green,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 25),

        _buildTile("Correct", result.correct.toString(), Icons.check_circle, Colors.green),
        _buildTile("Wrong", result.wrong.toString(), Icons.cancel, Colors.red),
        _buildTile("Skipped", result.skipped.toString(), Icons.skip_next, Colors.orange),
        _buildTile("Total Questions", result.totalQuestions.toString(), Icons.quiz, Colors.blue),
        _buildTile("Time", _formatDuration(result.totalTimeMs), Icons.timer, Colors.purple),
        _buildTile("Completed", completedAt, Icons.calendar_today, Colors.teal),

        const SizedBox(height: 30),

        SizedBox(
          height: 50,
          child: ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Practice Again"),
          ),
        ),

        const SizedBox(height: 12),

        SizedBox(
          height: 50,
          child: OutlinedButton(
            onPressed: () {
              Navigator.popUntil(
                context,
                (route) => route.isFirst,
              );
            },
            child: const Text("Go Home"),
          ),
        ),

        const SizedBox(height: 20),
      ],
    ),
  ),
),
    );
  }
}