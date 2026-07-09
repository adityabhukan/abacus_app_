import 'package:abacus_app11/features/presentation/pages/levels/level_detail_page.dart';
import 'package:abacus_app11/features/presentation/pages/levels/viewmodel/level_viewmodel.dart';
import 'package:abacus_app11/features/presentation/widgets/level_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LevelsPage extends StatefulWidget {
  const LevelsPage({super.key});

  @override
  State<LevelsPage> createState() =>
      _LevelsPageState();
}

class _LevelsPageState
    extends State<LevelsPage> {

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance
        .addPostFrameCallback((_) {
      context.read<LevelViewModel>()
          .getLevels();
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm =
        context.watch<LevelViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Levels"),
      ),

      body: RefreshIndicator(
        onRefresh: vm.refreshLevels,
        child: Builder(
          builder: (_) {

            if (vm.isLoading) {
              return const Center(
                child:
                    CircularProgressIndicator(),
              );
            }

            if (vm.errorMessage.isNotEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment:
                      MainAxisAlignment.center,
                  children: [

                    Text(vm.errorMessage),

                    const SizedBox(height: 15),

                    ElevatedButton(
                      onPressed:
                          vm.getLevels,
                      child: const Text(
                        "Retry",
                      ),
                    ),
                  ],
                ),
              );
            }

            if (vm.levels.isEmpty) {
              return const Center(
                child: Text(
                  "No Levels Available",
                ),
              );
            }

            return ListView.builder(
              physics:
                  const AlwaysScrollableScrollPhysics(),
              itemCount:
                  vm.levels.length,
              itemBuilder:
                  (context, index) {

                final level =
                    vm.levels[index];

                return LevelCard(
                  level: level,
                  onTap: () {

  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) =>
          LevelDetailPage(
        levelId: level.id,
      ),
    ),
  );

}
                );
              },
            );
          },
        ),
      ),
    );
  }
}