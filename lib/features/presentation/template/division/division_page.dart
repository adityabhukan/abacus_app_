import 'package:flutter/material.dart';

import '../test_pages/divison_test.dart';

class DivisionCustomConfigScreen extends StatefulWidget {
  const DivisionCustomConfigScreen({super.key});

  @override
  State<DivisionCustomConfigScreen> createState() => _DivisionCustomConfigScreenState();
}

class _DivisionCustomConfigScreenState extends State<DivisionCustomConfigScreen> {
  String _selectedDividend = "1 Digit";
  String _selectedDivisor = "1 Digit";
  int _questionCount = 20;
  bool _isTimed = true;

  final List<String> _dividendOptions = ["1 Digit", "2 Digits", "3 Digits", "4 Digits"];
  final List<String> _divisorOptions = ["1 Digit", "2 Digits", "3 Digits"];

  @override
  Widget build(BuildContext context) {
    const Color primaryBlue = Color(0xFF004AAD);
    const Color textColor = Color(0xFF003366);
    const Color surfaceBg = Color(0xFFF8F9FA);

    return Scaffold(
      backgroundColor: surfaceBg,
      appBar: _buildAppBar(textColor),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Division",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Configure your mental math session to challenge your skills and beat your personal records.",
              style: TextStyle(color: Colors.grey[600], fontSize: 16),
            ),
            const SizedBox(height: 32),
            
            // Difficulty Level Section
            _buildSection(
              title: "Difficulty Level",
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel("DIVIDEND DIGITS", textColor),
                  const SizedBox(height: 12),
                  _buildSelectionRow(
                    options: _dividendOptions,
                    selected: _selectedDividend,
                    onSelected: (val) => setState(() => _selectedDividend = val),
                    activeColor: primaryBlue,
                  ),
                  const SizedBox(height: 24),
                  _buildLabel("DIVISOR DIGITS", textColor),
                  const SizedBox(height: 12),
                  _buildSelectionRow(
                    options: _divisorOptions,
                    selected: _selectedDivisor,
                    onSelected: (val) => setState(() => _selectedDivisor = val),
                    activeColor: primaryBlue,
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Question Count Section
            _buildSection(
              title: "Question Count",
              icon: Icons.help_outline,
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
                    items: [5, 10,15, 20,25, 30, 50].map((int value) {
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
            
            // Practice Mode Section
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
            
            // Division Mastery Card
            
            
            // Start Test Button
            _buildStartButton(),
            
            const SizedBox(height: 80), // Bottom nav space
          ],
        ),
      ),
    
    );
  }

  PreferredSizeWidget _buildAppBar(Color textColor) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.menu, color: Color(0xFF003366)),
        onPressed: () {},
      ),
      title: const Text(
        "Abacus Master",
        style: TextStyle(color: Color(0xFF003366), fontWeight: FontWeight.bold),
      ),
      actions: [
        const Padding(
          padding: EdgeInsets.only(right: 16.0),
          child: CircleAvatar(
            radius: 18,
          ),
        ),
      ],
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
                Icon(icon, color: const Color(0xFF004AAD), size: 20),
                const SizedBox(width: 8),
              ],
              Text(
                title,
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

  Widget _buildLabel(String text, Color color) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w900,
        color: color.withValues(alpha: 0.7),
        letterSpacing: 1.2,
      ),
    );
  }

  Widget _buildSelectionRow({
    required List<String> options,
    required String selected,
    required Function(String) onSelected,
    required Color activeColor,
  }) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: options.map((option) {
          bool isSelected = selected == option;
          return GestureDetector(
            onTap: () => onSelected(option),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              decoration: BoxDecoration(
                color: isSelected ? activeColor : const Color(0xFFF3F4F5),
                borderRadius: BorderRadius.circular(30),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: activeColor.withValues(alpha: 0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        )
                      ]
                    : null,
              ),
              child: Text(
                option,
                style: TextStyle(
                  color: isSelected ? Colors.white : const Color(0xFF003366),
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }


  Widget _buildStartButton() {
    return Container(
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
        builder: (context) => const DivisionTestScreen(),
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
                Icon(Icons.play_arrow_rounded, color: Colors.white, size: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
