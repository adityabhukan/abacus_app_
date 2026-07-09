import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../data/models/answer_model.dart';
import 'viewmodels/practice_viewmodel.dart';
import 'practice_result_page.dart';


class PracticePage extends StatefulWidget {
  const PracticePage({super.key});

  @override
 State<PracticePage> createState() => _PracticePageState();
}

class _PracticePageState extends State<PracticePage> {

  final TextEditingController answerController =
      TextEditingController();

  int currentQuestion = 0;

final List<AnswerModel> answers = [];

Future<bool> _showExitDialog(
  PracticeViewModel vm,
) async {
  final result = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (dialogContext) {
      return StatefulBuilder(
        builder: (context, setStateDialog) {
          return AlertDialog(
            title: const Text("Exit Practice?"),
            content: const Text(
              "Your current practice session will be abandoned.",
            ),
            actions: [
              TextButton(
                onPressed: vm.isAbandoning
                    ? null
                    : () {
                        Navigator.pop(dialogContext, false);
                      },
                child: const Text("Cancel"),
              ),
              ElevatedButton(
                onPressed: vm.isAbandoning
                    ? null
                    : () async {
                        setStateDialog(() {});

                        final success =
                            await vm.abandonPractice();

                        if (!mounted) return;

                        if (success) {
                          Navigator.pop(
                            dialogContext,
                            true,
                          );
                        } else {
                          Navigator.pop(
                            dialogContext,
                            false,
                          );

                          ScaffoldMessenger.of(context)
                              .showSnackBar(
                            SnackBar(
                              content: Text(
                                vm.error ??
                                    "Failed to abandon practice.",
                              ),
                            ),
                          );
                        }
                      },
                child: vm.isAbandoning
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child:
                            CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      )
                    : const Text("Exit"),
              ),
            ],
          );
        },
      );
    },
  );

  return result ?? false;
}


  @override
  Widget build(BuildContext context) {

    final vm = context.watch<PracticeViewModel>();

    final session = vm.session;

    if (session == null) {
      return const Scaffold(
        body: Center(
          child: Text("No Practice Session"),
        ),
      );
    }

    final question =
        session.questions[currentQuestion];

    return PopScope(
  canPop: false,
  onPopInvokedWithResult: (didPop, result) async {
    if (didPop) return;

    final shouldExit = await _showExitDialog(vm);

    if (!mounted) return;

    if (shouldExit) {
      Navigator.pop(context);
    }
  },
  child: Scaffold(

      appBar: AppBar(
  title: Text(
    "Question ${currentQuestion + 1}/${session.questions.length}",
  ),
  leading: IconButton(
    icon: const Icon(Icons.close),
    onPressed: () async {
      final shouldExit = await _showExitDialog(vm);

      if (!mounted) return;

      if (shouldExit) {
        Navigator.pop(context);
      }
    },
  ),
),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            const SizedBox(height: 40),

            Text(
              question.expression,
              style: const TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 40),

            TextField(
              controller: answerController,
              keyboardType:
                  TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Answer",
                border: OutlineInputBorder(),
              ),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton(

                onPressed: vm.isLoading
    ? null
    : () async {

      if (answerController.text.trim().isEmpty) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Please enter an answer."),
    ),
  );
  return;
}

                  answers.add(
  AnswerModel(
    seq: question.seq,
    givenAnswer: int.tryParse(answerController.text),
    timeMs: 0,
    skippedFlag: false,
  ),
);
                  answerController.clear();

                  if (currentQuestion <
                      session.questions.length - 1) {

                    setState(() {

                      currentQuestion++;

                    });

                  } else {
  final result = await vm.submitPractice(answers);

if (!mounted) return;

if (result != null) {
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (_) => PracticeResultPage(
        result: result,
      ),
    ),
  );
} else {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        vm.error ?? "Practice Submission Failed",
      ),
    ),
  );
}
}

                },

                child: vm.isLoading
    ? const SizedBox(
        width: 22,
        height: 22,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          color: Colors.white,
        ),
      )
    : Text(
        currentQuestion ==
                session.questions.length - 1
            ? "Finish"
            : "Next",
      ),

              ),

            ),

          ],

        ),

      ),

        ),
);

  }
}