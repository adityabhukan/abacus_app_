import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../domain/entities/practice_detail_entity.dart';
import 'viewmodels/practice_detail_viewmodel.dart';

class PracticeDetailPage extends StatefulWidget {
  final String sessionId;

  const PracticeDetailPage({
    super.key,
    required this.sessionId,
  });

  @override
  State<PracticeDetailPage> createState() =>
      _PracticeDetailPageState();
}

class _PracticeDetailPageState
    extends State<PracticeDetailPage> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context
          .read<PracticeDetailViewModel>()
          .loadPracticeDetail(widget.sessionId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Practice Detail"),
      ),
      body: Consumer<PracticeDetailViewModel>(
        builder: (_, vm, __) {
          if (vm.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (vm.error != null) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Text(vm.error!),
              ),
            );
          }

          if (vm.detail == null) {
            return const Center(
              child: Text("No Practice Detail"),
            );
          }

          final detail = vm.detail!;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _SummaryCard(detail: detail),

              const SizedBox(height: 20),

              const Text(
                "Questions",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              ...detail.questions.map(
                (q) => _QuestionCard(question: q),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final PracticeDetail detail;

  const _SummaryCard({
    required this.detail,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _row("Mode", detail.mode),
            _row("Status", detail.status),
            _row("Level", detail.levelName),
            _row("Template", detail.templateName),
            const Divider(),
            _row("Score", "${detail.score}"),
            _row(
              "Accuracy",
              "${detail.accuracy.toStringAsFixed(1)} %",
            ),
            _row(
              "Correct",
              "${detail.correct}",
            ),
            _row(
              "Wrong",
              "${detail.wrong}",
            ),
            _row(
              "Attempted",
              "${detail.attempted}/${detail.totalQuestions}",
            ),
            _row(
              "Total Time",
              "${detail.totalTimeMs} ms",
            ),
            _row(
              "Average Time",
              "${detail.avgTimeMs} ms",
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(
    String title,
    String value,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 6,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(value),
        ],
      ),
    );
  }
}

class _QuestionCard extends StatelessWidget {
  final PracticeQuestionDetail question;

  const _QuestionCard({
    required this.question,
  });

  @override
  Widget build(BuildContext context) {
    Color badgeColor;
    String badgeText;

    if (question.isCorrect == true) {
      badgeColor = Colors.green;
      badgeText = "Correct";
    } else if (question.isCorrect == false) {
      badgeColor = Colors.red;
      badgeText = "Wrong";
    } else {
      badgeColor = Colors.orange;
      badgeText = "Not Attempted";
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Text(
              "Question ${question.seq}",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              question.expression,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              "Your Answer : ${question.givenAnswer ?? "-"}",
            ),

            Text(
              "Correct Answer : ${question.correctAnswer}",
            ),

            Text(
              "Time : ${question.timeMs ?? 0} ms",
            ),

            const SizedBox(height: 10),

            Chip(
              backgroundColor:
                  badgeColor.withOpacity(.15),
              label: Text(
                badgeText,
                style: TextStyle(
                  color: badgeColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}