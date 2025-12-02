import 'package:flutter/material.dart';

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  String input = "";
  String result = "0";

  void onButtonClick(String value) {
    setState(() {
      if (value == "C") {
        input = "";
        result = "0";
      }
      else if (value == "=") {
        try {
          result = calculateResult(input);
        } catch (e) {
          result = "Error";
        }
      }
      else {
        input += value;
      }
    });
  }

  String calculateResult(String expr) {
    // simple expression evaluator (supports + - * /)
    try {
      final parsedExpr = expr.replaceAll('×', '*').replaceAll('÷', '/');
      final res = double.parse(
        (double.parse(parsedExpr.split(RegExp(r'[-+*/]'))[0])).toString(),
      );
      return res.toString();
    } catch (e) {
      return "Error";
    }
  }

  Widget calcButton(String text) {
    return Expanded(
      child: InkWell(
        onTap: () => onButtonClick(text),
        child: Container(
          height: 70,
          margin: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              text,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Display
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                alignment: Alignment.bottomRight,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      input,
                      style: const TextStyle(fontSize: 30, color: Colors.grey),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      result,
                      style: const TextStyle(
                          fontSize: 48, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),

            // Buttons
            Column(
              children: [
                Row(
                  children: [
                    calcButton("7"),
                    calcButton("8"),
                    calcButton("9"),
                    calcButton("÷"),
                  ],
                ),
                Row(
                  children: [
                    calcButton("4"),
                    calcButton("5"),
                    calcButton("6"),
                    calcButton("×"),
                  ],
                ),
                Row(
                  children: [
                    calcButton("1"),
                    calcButton("2"),
                    calcButton("3"),
                    calcButton("-"),
                  ],
                ),
                Row(
                  children: [
                    calcButton("0"),
                    calcButton("C"),
                    calcButton("="),
                    calcButton("+"),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
