import 'package:flutter/material.dart';

class DivisionTestScreen extends StatefulWidget {
  const DivisionTestScreen({super.key});

  @override
  State<DivisionTestScreen> createState() => _DivisionTestScreenState();
}

class _DivisionTestScreenState extends State<DivisionTestScreen> with SingleTickerProviderStateMixin {
  late AnimationController _progressController;
  final bool _isCalculationPhase = true;
  String _userAnswer = "";
  
  // Mock session state - in a production app, these would come from a Provider or Bloc
  final int _currentQuestion = 1;
  final int _totalQuestions = 5;
  final int _correctCount = 0;
  final int _incorrectCount = 0;
  final String _speedInterval = "0.8s";
  
  // The current numbers being flashed
  final int _num1 = 82;
  final int _num2 = 2;

  @override
  void initState() {
    super.initState();
    // Circular progress animation matching the test speed
    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat();
  }

  @override
  void dispose() {
    _progressController.dispose();
    super.dispose();
  }

  void _handleKeyPress(String key) {
    setState(() {
      if (key == "delete") {
        if (_userAnswer.isNotEmpty) {
          _userAnswer = _userAnswer.substring(0, _userAnswer.length - 1);
        }
      } else if (_userAnswer.length < 8) {
        _userAnswer += key;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    const primaryBlue = Color(0xFF004AAD);
    const surfaceBg = Color(0xFFF8F9FA);
    const darkBlue = Color(0xFF003366);

    return Scaffold(
      backgroundColor: surfaceBg,
      appBar: _buildAppBar(darkBlue),
      body: Column(
        children: [
          _buildPerformanceHeader(darkBlue),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 24),
                  _buildCalculationDisplay(primaryBlue, darkBlue),
                  const SizedBox(height: 40),
                  _buildAnswerInput(primaryBlue, darkBlue),
                  const SizedBox(height: 32),
                  _buildSubmitButton(primaryBlue),
                  
                 
                  const SizedBox(height: 100), // Navigation spacing
                ],
              ),
            ),
          ),
        ],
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

  Widget _buildPerformanceHeader(Color textColor) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        children: [
          const Text(
            "Division",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF003366)),
          ),
          const SizedBox(height: 4),
          Text("Division 2 X 1 Integer", style: TextStyle(color: Colors.grey[600], fontSize: 12)),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatItem("PROGRESS", "$_currentQuestion / $_totalQuestions", textColor),
              _buildStatItem("CORRECT", "$_correctCount", Colors.orange[800]!),
              _buildStatItem("INCORRECT", "$_incorrectCount", Colors.red[800]!),
              _buildTimerStat(textColor),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, Color valueColor) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 0.5)),
        const SizedBox(height: 4),
        Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: valueColor)),
      ],
    );
  }

  Widget _buildTimerStat(Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          const Icon(Icons.hourglass_bottom, color: Color(0xFF004AAD), size: 18),
          const SizedBox(width: 4),
          Text("0 : 0 : 9", style: TextStyle(fontWeight: FontWeight.bold, color: textColor)),
        ],
      ),
    );
  }

  Widget _buildCalculationDisplay(Color primaryColor, Color textColor) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: primaryColor, width: 2),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("$_num1 ", style: TextStyle(fontSize: 48, fontWeight: FontWeight.w900, color: textColor)),
          const Text("/ ", style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.orange)),
          Text("$_num2 ", style: TextStyle(fontSize: 48, fontWeight: FontWeight.w900, color: textColor)),
          const Text("= ", style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildAnswerInput(Color primaryColor, Color textColor) {
    return Container(
      height: 72,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              enabled: false,
              textAlign: TextAlign.center,
              decoration: InputDecoration(
                hintText: "Enter Your Answer...",
                hintStyle: TextStyle(color: Colors.grey[400], fontSize: 24, fontWeight: FontWeight.bold),
                border: InputBorder.none,
              ),
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: textColor),
              controller: TextEditingController(text: _userAnswer),
            ),
          ),
          
        ],
      ),
    );
  }

  Widget _buildSubmitButton(Color primaryColor) {
    return Container(
      width: double.infinity,
      height: 64,
      decoration: BoxDecoration(
        color: const Color(0xFF34A853), // Green submit color
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.green.withValues(alpha: 0.3), blurRadius: 8, offset: const Offset(0, 4)),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {},
          child: const Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "SUBMIT",
                  style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 1.5),
                ),
                SizedBox(width: 12),
                Icon(Icons.send_rounded, color: Colors.white, size: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  

}
