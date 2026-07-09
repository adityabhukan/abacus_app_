import 'package:flutter/material.dart';

import 'test_screen/multiplication_test.dart';

class MultiplicationConfigScreen extends StatefulWidget {
  const MultiplicationConfigScreen({super.key});

  @override
  State<MultiplicationConfigScreen> createState() => _MultiplicationConfigScreenState();
}

class _MultiplicationConfigScreenState extends State<MultiplicationConfigScreen> {
  String _selectedLevel = "Level 1";
  int _questionCount = 5;
  bool _isTimed = true;

  final List<Map<String, String>> _levels = [
    {"id": "Level 1", "label": "2 Digit x 1 Digit"},
    {"id": "Level 2", "label": "3 Digit x 1 Digit"},
    {"id": "Level 3", "label": "3 Digit x 2 Digit"},
    {"id": "Level 4", "label": "4 Digit x 1 Digit"},
    {"id": "Level 5", "label": "4 Digit x 2 Digit"},
    {"id": "Expert", "label": "5 Digit x 2 Digit"},
  ];

  @override
  Widget build(BuildContext context) {
    const Color primaryBlue = Color(0xFF004AAD);
    const Color surfaceBg = Color(0xFFF8F9FA);

    return Scaffold(
      backgroundColor: surfaceBg,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Color(0xFF003366)),
          onPressed: () {},
        ),
        title: const Text(
          "Abacus Master",
          style: TextStyle(
            color: Color(0xFF003366),
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          const Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              radius: 18,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          children: [
            const Text(
              "Multiplication",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Color(0xFF003366),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Configure your practice session to master mental calculation speed.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[600], fontSize: 16),
            ),
            const SizedBox(height: 32),
            _buildSection(
              title: "Difficulty Level",
              icon: Icons.calculate_outlined,
              child: Column(
                children: _levels.map((level) => _buildLevelTile(level, primaryBlue)).toList(),
              ),
            ),
            const SizedBox(height: 16),
            _buildSection(
              title: "Question Count",
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F4F5),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<int>(
                    value: _questionCount,
                    isExpanded: true,
                    icon: const Icon(Icons.keyboard_arrow_down),
                    items: [5, 10, 15, 20].map((int value) {
                      return DropdownMenuItem<int>(
                        value: value,
                        child: Text("$value Questions"),
                      );
                    }).toList(),
                    onChanged: (val) => setState(() => _questionCount = val!),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            _buildSection(
              title: "Practice Mode",
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F4F5),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Timed Session", style: TextStyle(fontSize: 16)),
                    Switch(
                      value: _isTimed,
                      activeThumbColor: Colors.orange,
                      onChanged: (val) => setState(() => _isTimed = val),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            _buildMasteryPreview(primaryBlue),
            const SizedBox(height: 24),
            // START TEST BUTTON - UPDATED
            Container(
              width: double.infinity,
              height: 70,
              decoration: BoxDecoration(
                color: const Color(0xFFB45F06),
                borderRadius: BorderRadius.circular(40),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.15),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(40),
                  onTap: () {
                     Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const MultiplicationTestScreen(),
      ),
    );
                  },
                  child: const Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "START TEST",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                        SizedBox(width: 10),
                        Icon(
                          Icons.play_arrow_rounded,
                          color: Colors.white,
                          size: 24,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 100), // Space for bottom nav
          ],
        ),
      ),
    );
  }

  Widget _buildSection({required String title, IconData? icon, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (icon != null) ...[
                Icon(icon, color: Colors.orange[800], size: 20),
                const SizedBox(width: 8),
              ],
              Text(
                title.toUpperCase(),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF003366),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }

  Widget _buildLevelTile(Map<String, String> level, Color primaryColor) {
    bool isSelected = _selectedLevel == level["id"];
    return GestureDetector(
      onTap: () => setState(() => _selectedLevel = level["id"]!),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? primaryColor : const Color(0xFFF3F4F5),
          borderRadius: BorderRadius.circular(16),
          boxShadow: isSelected
              ? [BoxShadow(color: primaryColor.withValues(alpha: 0.3), blurRadius: 8, offset: const Offset(0, 4))]
              : null,
        ),
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  level["id"]!.toUpperCase(),
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: isSelected ? Colors.white70 : Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  level["label"]!,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: isSelected ? Colors.white : const Color(0xFF003366),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMasteryPreview(Color primaryColor) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: primaryColor,
        borderRadius: BorderRadius.circular(32),
      ),
      child: Column(
        children: [
          const CircleAvatar(
            backgroundColor: Colors.white24,
            child: Icon(Icons.star, color: Colors.white),
          ),
          const SizedBox(height: 16),
          const Text(
            "Mastery Preview",
            style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            "You're on track to earn the 'Multiplication Apprentice' badge!",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 24),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Goal Progress", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              Text("80%", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: const LinearProgressIndicator(
              value: 0.8,
              minHeight: 12,
              backgroundColor: Colors.white12,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.orange),
            ),
          ),
        ],
      ),
    );
  }
}
