import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../domain/entities/practice_history_entity.dart';

import 'practice_detail_page.dart';
import 'viewmodels/practice_history_viewmodel.dart';

class PracticeHistoryPage extends StatefulWidget {
  const PracticeHistoryPage({super.key});

  @override
  State<PracticeHistoryPage> createState() =>
      _PracticeHistoryPageState();
}

class _PracticeHistoryPageState
    extends State<PracticeHistoryPage> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PracticeHistoryViewModel>().loadHistory(
            refresh: true,
          );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Practice History"),
      ),
      body: Consumer<PracticeHistoryViewModel>(
        builder: (_, vm, __) {
          if (vm.isLoading && vm.history.isEmpty) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (vm.error != null && vm.history.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Text(vm.error!),
              ),
            );
          }

          if (vm.history.isEmpty) {
            return RefreshIndicator(
              onRefresh: vm.refreshHistory,
              child: ListView(
                children: const [
                  SizedBox(height: 250),
                  Center(
                    child: Text(
                      "No Practice History Found",
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: vm.refreshHistory,
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: vm.history.length,
              itemBuilder: (_, index) {
                final item = vm.history[index];

                return _HistoryCard(item: item);
              },
            ),
          );
        },
      ),
    );
  }
}

class _HistoryCard extends StatelessWidget {
  final PracticeHistory item;

  const _HistoryCard({
    required this.item,
  });

  Color _statusColor() {
    switch (item.status.toLowerCase()) {
      case "completed":
        return Colors.green;

      case "abandoned":
        return Colors.red;

      case "in_progress":
        return Colors.orange;

      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => PracticeDetailPage(
        sessionId: item.id,
      ),
    ),
  );
},
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      item.mode.toUpperCase(),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  Chip(
                    backgroundColor:
                        _statusColor().withOpacity(.15),
                    label: Text(
                      item.status,
                      style: TextStyle(
                        color: _statusColor(),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              Row(
                children: [
                  Expanded(
                    child: Text(
                      "Score : ${item.score}",
                    ),
                  ),
                  Expanded(
                    child: Text(
                      "Accuracy : ${item.accuracy.toStringAsFixed(1)}%",
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              Row(
                children: [
                  Expanded(
                    child: Text(
                      "Correct : ${item.correct}",
                    ),
                  ),
                  Expanded(
                    child: Text(
                      "Wrong : ${item.wrong}",
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              Row(
                children: [
                  Expanded(
                    child: Text(
                      "Attempted : ${item.attempted}/${item.totalQuestions}",
                    ),
                  ),
                ],
              ),

              const Divider(height: 24),

              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Started : ${DateFormat('dd MMM yyyy, hh:mm a').format(item.startedAt.toLocal())}",
                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ),

              if (item.completedAt != null)
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      "Completed : ${DateFormat('dd MMM yyyy, hh:mm a').format(item.completedAt!.toLocal())}",
                      style: const TextStyle(
                        color: Colors.grey,
                      ),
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