import 'package:abacus_app11/features/presentation/pages/levels/viewmodel/level_viewmodel.dart';
import 'package:abacus_app11/features/presentation/pages/practice_page.dart/start_practice_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class LevelDetailPage extends StatefulWidget {
  final String levelId;

  const LevelDetailPage({
    super.key,
    required this.levelId,
  });

  @override
  State<LevelDetailPage> createState() =>
      _LevelDetailPageState();
}

class _LevelDetailPageState
    extends State<LevelDetailPage> {


      @override
void dispose() {
  context
      .read<LevelViewModel>()
      .clearSelectedLevel();

  super.dispose();
}


  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance
        .addPostFrameCallback((_) {
      context
          .read<LevelViewModel>()
          .getLevelById(widget.levelId);
    });
  }

  @override
  Widget build(BuildContext context) {

    final vm =
        context.watch<LevelViewModel>();

    if (vm.isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (vm.errorMessage.isNotEmpty) {
      return Scaffold(
        appBar: AppBar(),
        body: Center(
          child: Text(vm.errorMessage),
        ),
      );
    }

    final level = vm.selectedLevel;

    if (level == null) {
      return const Scaffold(
        body: Center(
          child: Text("Level not found"),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(level.name),
      ),

      body: SingleChildScrollView(
        padding:
            const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [

            Text(
              level.name,
              style: const TextStyle(
                fontSize: 28,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              level.description,
              style:
                  const TextStyle(
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 30),

            Card(
              child: Padding(
                padding:
                    const EdgeInsets.all(16),
                child: Column(
                  children: [

                    ListTile(
                      leading: const Icon(
                          Icons.calculate),
                      title:
                          const Text(
                        "Operations",
                      ),
                      subtitle: Text(
                        level.operations.join(
                            ", "),
                      ),
                    ),

                    ListTile(
                      leading: const Icon(
                          Icons.pin),
                      title:
                          const Text(
                        "Digits",
                      ),
                      subtitle: Text(
                        "${level.digits}",
                      ),
                    ),

                    ListTile(
                      leading: const Icon(
                          Icons.table_rows),
                      title:
                          const Text(
                        "Rows",
                      ),
                      subtitle: Text(
                        "${level.rows}",
                      ),
                    ),

                    ListTile(
                      leading: const Icon(
                          Icons.swap_vert),
                      title:
                          const Text(
                        "Range",
                      ),
                      subtitle: Text(
                        "${level.minRange} - ${level.maxRange}",
                      ),
                    ),

                    ListTile(
                      leading: Icon(
                        level.isActive
                            ? Icons.check_circle
                            : Icons.cancel,
                        color:
                            level.isActive
                                ? Colors.green
                                : Colors.red,
                      ),
                      title:
                          const Text(
                        "Status",
                      ),
                      subtitle: Text(
                        level.isActive
                            ? "Active"
                            : "Inactive",
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => StartPracticePage(
          // Temporary value until templateId comes from API
          templateId: "6a429d610f5ea7e93ed8b9c3",
        ),
      ),
    );
  },
  child: const Text("Start Practice"),
)
              ),
            
          ],
        ),
      ),
    );
  }
}