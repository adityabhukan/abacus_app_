import 'package:abacus_app11/features/presentation/pages/practice_page.dart/viewmodels/practice_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'practice_page.dart';

class StartPracticePage extends StatefulWidget {
  final String templateId;

  const StartPracticePage({
    super.key,
    required this.templateId,
  });

  @override
  State<StartPracticePage> createState() =>
      _StartPracticePageState();
}

class _StartPracticePageState
    extends State<StartPracticePage> {

  String mode = "free";

  int questions = 10;

  @override
  Widget build(BuildContext context) {

    final vm =
        Provider.of<PracticeViewModel>(context);

    return Scaffold(

      appBar: AppBar(
        title: const Text("Start Practice"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            const Text(
              "Practice Mode",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            DropdownButton<String>(

              value: mode,

              isExpanded: true,

              items: const [

                DropdownMenuItem(
                  value: "free",
                  child: Text("Free"),
                ),

                DropdownMenuItem(
                  value: "timed",
                  child: Text("Timed"),
                ),

                DropdownMenuItem(
                  value: "mixed",
                  child: Text("Mixed"),
                ),
              ],

              onChanged: (value) {
                setState(() {
                  mode = value!;
                });
              },
            ),

            const SizedBox(height: 30),

            const Text(
              "Questions",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            Slider(
              value: questions.toDouble(),
              min: 5,
              max: 50,
              divisions: 9,
              label: questions.toString(),

              onChanged: (value) {

                setState(() {

                  questions = value.toInt();

                });

              },

            ),

            Text("$questions Questions"),

            const Spacer(),

            SizedBox(

              width: double.infinity,

              height: 55,

              child: ElevatedButton(

                onPressed: vm.isLoading
                    ? null
                    : () async {

                        await vm.startSession(

                          templateId:
                              widget.templateId,

                          mode: mode,

                          numQuestions: questions,

                        );

                        if (!mounted) return;

                        if (vm.session != null) {

                          Navigator.push(

                            context,

                            MaterialPageRoute(

                              builder: (_) =>
                                  const PracticePage(),

                            ),

                          );

                        }

                      },

                child: vm.isLoading
                    ? const CircularProgressIndicator()
                    : const Text("Start Practice"),

              ),

            ),

          ],

        ),

      ),

    );

  }

}