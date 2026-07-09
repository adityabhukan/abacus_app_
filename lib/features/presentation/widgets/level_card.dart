import 'package:abacus_app11/features/data/models/level_model.dart';
import 'package:flutter/material.dart';

class LevelCard extends StatelessWidget {
  final LevelModel level;
  final VoidCallback onTap;

  const LevelCard({
    super.key,
    required this.level,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [

              Text(
                level.name,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(level.description),

              const SizedBox(height: 15),

              Wrap(
                spacing: 8,
                children: level.operations
                    .map(
                      (e) => Chip(
                        label: Text(e),
                      ),
                    )
                    .toList(),
              ),

              const SizedBox(height: 15),

              Row(
                children: [

                  const Icon(Icons.calculate),

                  const SizedBox(width: 8),

                  Text(
                    "${level.digits} Digit",
                  ),

                  const Spacer(),

                  Text(
                    "Rows : ${level.rows}",
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}