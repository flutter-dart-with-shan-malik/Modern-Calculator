import 'dart:math';

import 'package:flutter/material.dart';

// Expression evaluator (supports multiple operators with precedence)
double evaluateExpression(String expression) {
  expression = expression.replaceAll('×', '*').replaceAll('÷', '/');

  List<String> tokens = [];
  String numberBuffer = '';

  // Tokenize
  for (int i = 0; i < expression.length; i++) {
    String ch = expression[i];
    if ('0123456789.'.contains(ch)) {
      numberBuffer += ch;
    } else if ('+-*/%'.contains(ch)) {
      if (numberBuffer.isNotEmpty) {
        tokens.add(numberBuffer);
        numberBuffer = '';
      }
      tokens.add(ch);
    }
  }
  if (numberBuffer.isNotEmpty) tokens.add(numberBuffer);

  // First pass: *, /, %
  for (int i = 0; i < tokens.length; i++) {
    if (tokens[i] == '*' || tokens[i] == '/' || tokens[i] == '%') {
      double left = double.parse(tokens[i - 1]);
      double right = double.parse(tokens[i + 1]);
      double result = 0;
      if (tokens[i] == '*') result = left * right;
      if (tokens[i] == '/') result = left / right;
      if (tokens[i] == '%') result = left % right;
      tokens.replaceRange(i - 1, i + 2, [result.toString()]);
      i = 0;
    }
  }

  // Second pass: +, -
  for (int i = 0; i < tokens.length; i++) {
    if (tokens[i] == '+' || tokens[i] == '-') {
      double left = double.parse(tokens[i - 1]);
      double right = double.parse(tokens[i + 1]);
      double result = 0;
      if (tokens[i] == '+') result = left + right;
      if (tokens[i] == '-') result = left - right;
      tokens.replaceRange(i - 1, i + 2, [result.toString()]);
      i = 0;
    }
  }

  return double.parse(tokens[0]);
}

class Design extends StatefulWidget {
  const Design({super.key});

  @override
  State<Design> createState() => _DesignState();
}

class _DesignState extends State<Design> {
  String displayedResult = '';
  final TextEditingController _controller = TextEditingController();

  void _onPressed(String value) {
    setState(() {
      _controller.text += value;
    });
  }

  void _clear() {
    setState(() {
      _controller.clear();
      displayedResult = '';
    });
  }

  void _backSpace() {
    setState(() {
      if (_controller.text.isNotEmpty) {
        _controller.text =
            _controller.text.substring(0, _controller.text.length - 1);
      }
    });
  }

  void mainAns() {
    try {
      double result = evaluateExpression(_controller.text);
      setState(() {
        displayedResult = result.toString();
        _controller.text = result.toString();
      });
    } catch (e) {
      setState(() {
        displayedResult = "Error";
      });
    }
  }

  void _squareLastNumber() {
    String input = _controller.text;
    if (input.isEmpty) return;

    // Find the last number in the expression
    int lastOpIndex = input.lastIndexOf(RegExp(r'[+\-*/%]'));
    String lastNumber = input.substring(lastOpIndex + 1);

    if (lastNumber.isNotEmpty) {
      double num = double.parse(lastNumber);
      double sq = num * num;
      setState(() {
        // Replace last number with its square
        _controller.text =
            input.substring(0, lastOpIndex + 1) + sq.toString();
        displayedResult = sq.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final buttonSize = screenHeight * 0.09; 
    final size=MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.black),
        centerTitle: true,
        backgroundColor: Colors.lightGreen,
        title: const Text(
          "Calculator",
          style: TextStyle(
              color: Colors.black,
              fontFamily: "Times New Roman",
              fontSize: 25,
              fontWeight: FontWeight.bold),
        ),
      ),
      body: SizedBox(
        height: size.height*0.9,
        child: Column(
          children: [
            const SizedBox(height: 10),
        
            // Display result (scrollable, no overflow)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                reverse: true,
                child: Text(
                  displayedResult,
                  softWrap: false,
                  overflow: TextOverflow.visible,
                  style: const TextStyle(
                    color: Colors.red,
                    fontSize: 60,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
        
            const SizedBox(height: 20),
        
            // Input field (scrollable, no overflow)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                reverse: true,
                child: SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: TextField(
                    textAlign: TextAlign.right,
                    controller: _controller,
                    style: const TextStyle(
                      fontSize: 45,
                      fontWeight: FontWeight.bold,
                    ),
                    readOnly: true,
                    maxLines: 1,
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      focusedBorder: InputBorder.none,
                    ),
                  ),
                ),
              ),
            ),
        
            const SizedBox(height: 15),
        
            // Buttons
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      _row(["AC", "%", "C", "/"],
                          [Colors.blue, Colors.blue, Colors.blue, Colors.blue],
                          buttonSize),
                      _row(["7", "8", "9", "*"],
                          [Colors.black, Colors.black, Colors.black, Colors.blue],
                          buttonSize),
                      _row(["4", "5", "6", "-"],
                          [Colors.black, Colors.black, Colors.black, Colors.blue],
                          buttonSize),
                      _row(["1", "2", "3", "+"],
                          [Colors.black, Colors.black, Colors.black, Colors.blue],
                          buttonSize),
                      _row(["00", "0", ".", "sq"],
                          [Colors.black, Colors.black, Colors.black, Colors.blue],
                          buttonSize),
                      const SizedBox(height: 5),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: TextButton(
                          style: TextButton.styleFrom(
                            backgroundColor: Colors.green,
                           
                          ),
                          onPressed: mainAns, child: Text('Ans',
                          style: TextStyle(
                            fontFamily: 'Times New Roman',
                            fontSize: size.height*0.05,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),))
                      )
                    ],
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _row(List<String> texts, List<Color> colors, double buttonSize) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      child: Row(
        children: List.generate(texts.length, (index) {
          String text = texts[index];
          Color color = colors[index];
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: _buildButton(text, color, buttonSize),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildButton(String text, Color color, double size) {
    return TextButton(
      style: TextButton.styleFrom(
        backgroundColor: color,
        shape: const CircleBorder(),
        padding: EdgeInsets.all(size * 0.3), // responsive padding
      ),
      onPressed: () {
        if (text == "AC") {
          _clear();
        } else if (text == "C") {
          _backSpace();
        } else if (text == "sq") {
          _squareLastNumber();
        } else {
          _onPressed(text);
        }
      },
      child: Text(
        text,
        style: TextStyle(
          fontSize: size * 0.30, // responsive font size
          color: color == Colors.black ? Colors.white : Colors.black,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}


