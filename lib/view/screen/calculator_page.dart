import 'package:flutter/material.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({Key? key}) : super(key: key);

  @override
  _CalculatorPageState createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String _output = "0";
  String _operand1 = "";
  String _operator = "";
  bool _shouldResetOutput = false;

  void _onButtonPressed(String buttonText) {
    setState(() {
      if (buttonText == "AC") {
        _output = "0";
        _operand1 = "";
        _operator = "";
        _shouldResetOutput = false;
      } else if (buttonText == "+/-") {
        double val = double.tryParse(_output) ?? 0;
        _output = (val * -1).toString().replaceAll(RegExp(r'\.0$'), '');
      } else if (buttonText == "%") {
        double val = double.tryParse(_output) ?? 0;
        _output = (val / 100).toString();
      } else if (["+", "-", "×", "÷"].contains(buttonText)) {
        _operand1 = _output;
        _operator = buttonText;
        _shouldResetOutput = true;
      } else if (buttonText == "=") {
        _calculateResult();
      } else if (buttonText == ".") {
        if (!_output.contains(".")) {
          _output = _output + ".";
        }
      } else {
        if (_shouldResetOutput || _output == "0") {
          _output = buttonText;
          _shouldResetOutput = false;
        } else {
          _output = _output + buttonText;
        }
      }
    });
  }

  void _calculateResult() {
    if (_operand1.isEmpty || _operator.isEmpty) return;

    double num1 = double.parse(_operand1);
    double num2 = double.parse(_output);
    double result = 0.0;

    switch (_operator) {
      case "+": result = num1 + num2; break;
      case "-": result = num1 - num2; break;
      case "×": result = num1 * num2; break;
      case "÷":
        if (num2 == 0) {
          _output = "Error";
          return;
        }
        result = num1 / num2;
        break;
    }

    _output = result.toString().replaceAll(RegExp(r'\.0$'), '');
    _operand1 = "";
    _operator = "";
  }

  // --- التعديل هنا لتكبير الأزرار ---
  Widget _buildButton(String buttonText, Color buttonColor, Color textColor, {bool isLarge = false}) {
    return Expanded(
      flex: isLarge ? 2 : 1,
      child: Padding(
        padding: const EdgeInsets.all(10.0), // زيادة المسافة بين الأزرار
        child: ElevatedButton(
          onPressed: () => _onButtonPressed(buttonText),
          style: ElevatedButton.styleFrom(
            backgroundColor: buttonColor,
            foregroundColor: textColor,
            // زيادة الـ padding تجعل الزر أكبر
            padding: const EdgeInsets.symmetric(vertical: 30.0),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24.0),
            ),
            elevation: 6,
          ),
          child: Text(
            buttonText,
            style: const TextStyle(
              fontSize: 32.0, // تكبير حجم الخط داخل الزر
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101010), // خلفية سوداء فخمة
      body: Column(
        children: [
          // شاشة عرض الرقم
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
              child: SingleChildScrollView(
                reverse: true,
                scrollDirection: Axis.horizontal,
                child: Text(
                  _output,
                  style: const TextStyle(
                    fontSize: 90, // تكبير خط الشاشة أيضاً
                    color: Colors.white,
                    fontWeight: FontWeight.w200,
                  ),
                ),
              ),
            ),
          ),

          // منطقة الأزرار (أكبر الآن)
          Padding(
            padding: const EdgeInsets.only(bottom: 30, left: 8, right: 8),
            child: Column(
              children: [
                Row(
                  children: [
                    _buildButton("AC", Colors.grey[400]!, Colors.black),
                    _buildButton("+/-", Colors.grey[400]!, Colors.black),
                    _buildButton("%", Colors.grey[400]!, Colors.black),
                    _buildButton("÷", Colors.orangeAccent, Colors.white),
                  ],
                ),
                Row(
                  children: [
                    _buildButton("7", const Color(0xFF333333), Colors.white),
                    _buildButton("8", const Color(0xFF333333), Colors.white),
                    _buildButton("9", const Color(0xFF333333), Colors.white),
                    _buildButton("×", Colors.orangeAccent, Colors.white),
                  ],
                ),
                Row(
                  children: [
                    _buildButton("4", const Color(0xFF333333), Colors.white),
                    _buildButton("5", const Color(0xFF333333), Colors.white),
                    _buildButton("6", const Color(0xFF333333), Colors.white),
                    _buildButton("-", Colors.orangeAccent, Colors.white),
                  ],
                ),
                Row(
                  children: [
                    _buildButton("1", const Color(0xFF333333), Colors.white),
                    _buildButton("2", const Color(0xFF333333), Colors.white),
                    _buildButton("3", const Color(0xFF333333), Colors.white),
                    _buildButton("+", Colors.orangeAccent, Colors.white),
                  ],
                ),
                Row(
                  children: [
                    _buildButton("0", const Color(0xFF333333), Colors.white, isLarge: true),
                    _buildButton(".", const Color(0xFF333333), Colors.white),
                    _buildButton("=", Colors.orange, Colors.white),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}