import 'package:flutter/material.dart';

class AdditionTestScreen extends StatefulWidget {
  const AdditionTestScreen({super.key});

  @override
  State<AdditionTestScreen> createState() => _AdditionTestScreenState();
}

class _AdditionTestScreenState extends State<AdditionTestScreen> with SingleTickerProviderStateMixin {
  late AnimationController _progressController;
  bool _isCalculationComplete = false;
  String _answer = "";
  
  // Mock Data - In a real app, these would come from your state management/config
  final int _currentRow = 10;
  final int _totalRows = 10;
  final String _accuracy = "92%";
  final String _speed = "0.8s";
  final int _currentNumber = 91;

  @override
  void initState() {
    super.initState();
    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800), // 0.8s interval
    )..repeat();
  }

  @override
  void dispose() {
    _progressController.dispose();
    super.dispose();
  }

  void _finishTest() {
    setState(() {
      _isCalculationComplete = true;
      _progressController.stop();
    });
  }

  void _onKeyPress(String value) {
    setState(() {
      if (value == "delete") {
        if (_answer.isNotEmpty) _answer = _answer.substring(0, _answer.length - 1);
      } else if (value == "OK") {
        // Handle final submission logic
        debugPrint("Answer submitted: $_answer");
      } else {
        if (_answer.length < 6) _answer += value;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF004AAD);
    const surfaceColor = Color(0xFFF8F9FA);
    const textColor = Color(0xFF003366);

    return Scaffold(
      backgroundColor: surfaceColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: textColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Addition Test",
          style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.pause_presentation, color: textColor),
            onPressed: () {},
          ),
        ],
      ),
      body: Stack(
        children: [
          Column(
            children: [
              _buildPerformanceHeader(textColor),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildVisualization(primaryColor, textColor),
                    const SizedBox(height: 32),
                    if (!_isCalculationComplete) ...[
                      const Text(
                        "Calculation Complete!",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: textColor),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Enter your answer below",
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton.icon(
                        onPressed: _finishTest,
                        icon: const Icon(Icons.done_all),
                        label: const Text("Finish Test"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        ),
                      ),
                    ] else ...[
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 40),
                        child: Text(
                          "Visualize the beads moving on your internal abacus...",
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.grey[600], fontSize: 16),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              // Conditional Keypad visibility
              AnimatedContainer(
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeOutCubic,
                height: _isCalculationComplete ? 420 : 0,
                child: _isCalculationComplete ? _buildNumericKeypad(primaryColor, textColor) : const SizedBox.shrink(),
              ),
            ],
          ),
        ],
      ),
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
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildHeaderStat("PROGRESS", "Row $_currentRow / $_totalRows", textColor),
          _buildDivider(),
          _buildHeaderStat("ACCURACY", _accuracy, Colors.orange[800]!),
          _buildDivider(),
          _buildHeaderStat("SPEED", _speed, textColor),
        ],
      ),
    );
  }

  Widget _buildHeaderStat(String label, String value, Color valueColor) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1)),
        const SizedBox(height: 6),
        Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: valueColor)),
      ],
    );
  }

  Widget _buildDivider() {
    return Container(height: 30, width: 1, color: Colors.grey[200]);
  }

  Widget _buildVisualization(Color primaryColor, Color textColor) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: 260,
          height: 260,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.grey.withValues(alpha: 0.1), width: 15),
          ),
        ),
        SizedBox(
          width: 250,
          height: 250,
          child: AnimatedBuilder(
            animation: _progressController,
            builder: (context, child) {
              return CircularProgressIndicator(
                value: _progressController.value,
                strokeWidth: 15,
                backgroundColor: Colors.transparent,
                valueColor: AlwaysStoppedAnimation<Color>(primaryColor),
              );
            },
          ),
        ),
        Text(
          "$_currentNumber",
          style: TextStyle(fontSize: 72, fontWeight: FontWeight.w900, color: textColor),
        ),
      ],
    );
  }

  Widget _buildNumericKeypad(Color primaryColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 40),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 20, offset: Offset(0, -5))],
      ),
      child: Column(
        children: [
          Text("ENTER YOUR ANSWER", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: textColor, letterSpacing: 1.5)),
          const SizedBox(height: 20),
          _buildAnswerField(primaryColor, textColor),
          const SizedBox(height: 24),
          _buildKeypadGrid(primaryColor, textColor),
        ],
      ),
    );
  }

  Widget _buildAnswerField(Color primaryColor, Color textColor) {
    return Container(
      width: double.infinity,
      height: 61,
      decoration: BoxDecoration(
        border: Border.all(color: primaryColor, width: 2),
        borderRadius: BorderRadius.circular(16),
      ),
      alignment: Alignment.center,
      child: Text(
        _answer.isEmpty ? "Type here.." : _answer,
        style: TextStyle(
          fontSize: 28,
          color: _answer.isEmpty ? Colors.grey[400] : textColor,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildKeypadGrid(Color primaryColor, Color textColor) {
    final keys = ["1", "2", "3", "4", "5", "6", "7", "8", "9", "delete", "0", "OK"];
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 2.0,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
      ),
      itemCount: keys.length,
      itemBuilder: (context, index) {
        final key = keys[index];
        if (key == "delete") {
          return _buildKey(const Icon(Icons.backspace_outlined, color: Colors.red), () => _onKeyPress("delete"), color: Colors.red[50]);
        } else if (key == "OK") {
          return _buildKey(const Text("OK", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)), () => _onKeyPress("OK"), color: Colors.orange[600]);
        }
        return _buildKey(Text(key, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: textColor)), () => _onKeyPress(key));
      },
    );
  }

  Widget _buildKey(Widget child, VoidCallback onTap, {Color? color}) {
    return Material(
      color: color ?? const Color(0xFFF3F4F5),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          alignment: Alignment.center,
          child: child,
        ),
      ),
    );
  }
}

























// import 'package:abacus_app11/addition_page.dart';
// import 'package:abacus_app11/widgets/addition_widgets/ready_circle.dart';
// import 'package:flutter/material.dart';

// class AdditionAns extends StatefulWidget {
//   const AdditionAns({super.key, Object? userName});

//   @override
//   State<AdditionAns> createState() => _Additionans();
// }

// class _Additionans extends State<AdditionAns> {

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//       child: SingleChildScrollView(
//         padding: EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                  IconButton(
//                   onPressed: () {
//         Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => const AdditionPage(),
//       ),
//     );},
      
//                   icon: Icon(Icons.arrow_back),
//                 ),

//                  SizedBox(width: 10),

//                  Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         "Addition Test - Enter Answer",
//                         style: TextStyle(
//                           color: Color(0xFF004AAD),
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),

//                 CircleAvatar(
//                     radius: 22,
                
//                   ),
//               ],
//             ),

//           SizedBox(height: 20,),
//             Container(
//               width: double.infinity,
//               padding:  EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//               decoration: BoxDecoration(
//               color:  Color(0xFFF8F8F8),
//               borderRadius: BorderRadius.circular(30),
//               border: Border.all(
//                 color:  Color(0xFF004AAD),
//                 width: 1.5,
//             ),
//           ),
//             child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                  Text(
//               "LIVE PERFORMANCE",
//               style: TextStyle(
//                 fontSize: 12,
//                 fontWeight: FontWeight.bold,
//                 color: Color(0xFF4F4F4F),
//                 letterSpacing: 0.8,
//               ),
//             ),

//              SizedBox(height: 10),

//             Row(
//               children: [
//                 // Accuracy
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       "Accuracy",
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: Colors.grey,
//                       ),
//                     ),
//                     SizedBox(height: 2),
//                     Text(
//                       "--",
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ],
//                 ),

//                  SizedBox(width: 30),

//                 // Speed
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       "Speed",
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: Colors.grey,
//                       ),
//                     ),
//                     SizedBox(height: 2),
//                     Text(
//                       "0.8s",
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                         color: Color(0xFFB45F06),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),

//       Container(
//         width: 50,
//         height: 50,
//         decoration:  BoxDecoration(
//           color: Color(0xFFEFF4FF),
//           shape: BoxShape.circle,
//         ),
//         child:  Icon(
//           Icons.bolt,
//           color: Color(0xFF004AAD),
//           size: 30,
//         ),
//       ),
//     ],
//   ),
// ),

//     SizedBox(height: 20,),
//       Center(
//       child: ReadyCircle(
//       currentRow: 0,
//       totalRows: 10,
//     ),
//   ),
// SizedBox(height: 40,),
//       Column(
//   crossAxisAlignment: CrossAxisAlignment.center,
//   children: [
//      Text(
//       "ENTER YOUR ANSWER",
//       style: TextStyle(
//         fontSize: 16,
//         fontWeight: FontWeight.bold,
//         color: Color(0xFF004AAD),
//         letterSpacing: 2,
//       ),
//     ),

//      SizedBox(height: 18),

//     SizedBox(
//       height: 100,
//       child: TextField(
//         textAlign: TextAlign.center,
//         style:  TextStyle(
//           fontSize: 34,
//           fontWeight: FontWeight.bold,
//           color: Colors.black87,
//         ),
//         decoration: InputDecoration(
//           hintText: "Type here...",
//           hintStyle: TextStyle(
//             fontSize: 30,
//             fontWeight: FontWeight.bold,
//             color: Colors.grey.shade300,
//           ),
//           suffixIcon: Icon(
//             Icons.edit_outlined,
//             color: Colors.grey.shade400,
//             size: 32,
//           ),
//           filled: true,
//           fillColor: const Color(0xFFF8F8F8),
//           contentPadding:  EdgeInsets.symmetric(
//             horizontal: 10,
//             vertical: 15,
//           ),
//           enabledBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(38),
//             borderSide:  BorderSide(
//               color: Color(0xFF004AAD),
//               width: 2,
//             ),
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(38),
//             borderSide:  BorderSide(
//               color: Color(0xFF004AAD),
//               width: 2.5,
//             ),
//           ),
//         ),
//       ),
//     ),
//   ],
// ),
//                   ],
//         ),
//       ),
//     )
//     );
//   }
// }