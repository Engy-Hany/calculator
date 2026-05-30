import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';
import 'calc_button.dart';

class CalculatorScreen extends StatefulWidget {
  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String displayInput = '';

  void onButtonPressed(String value) {
    setState(() {
      if (value == 'AC') {
        displayInput = '';
      } else if (value == '=') {
        if (displayInput.isEmpty) return;
        try {
          String finalExpression = displayInput.replaceAll('×', '*').replaceAll(
              '÷', '/');
          Parser p = Parser();
          Expression exp = p.parse(finalExpression);
          ContextModel cm = ContextModel();
          double eval = exp.evaluate(EvaluationType.REAL, cm);
          displayInput =
          (eval % 1 == 0) ? eval.toInt().toString() : eval.toString();
        } catch (e) {
          displayInput = 'Error';
        }
      } else if (value == 'back') {
        if (displayInput.isNotEmpty)
          displayInput = displayInput.substring(0, displayInput.length - 1);
      } else {
        displayInput += value;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
          child: Column(
            children: [
              Expanded(
                child: Container(
                  width: double.infinity,
                  alignment: Alignment.bottomRight,
                  padding: const EdgeInsets.only(bottom: 30, right: 10),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    reverse: true,
                    child: Text(
                      displayInput.isEmpty ? '0' : displayInput,
                      style: const TextStyle(fontSize: 60,
                          fontWeight: FontWeight.w400,
                          color: Colors.black),
                    ),
                  ),
                ),
              ),

              Column(
                children: [
                  _buildRow(['AC', '%', 'back', '÷']),
                  const SizedBox(height: 16),
                  _buildRow(['7', '8', '9', '×']),
                  const SizedBox(height: 16),
                  _buildRow(['4', '5', '6', '-']),
                  const SizedBox(height: 16),
                  _buildRow(['1', '2', '3', '+']),
                  const SizedBox(height: 16),
                  _buildRow(['00', '0', '.', '=']),
                  const SizedBox(height: 10),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget _buildRow(List<String> buttons) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: buttons.map((text) {
        bool isOperator = ['÷', '×', '-', '+', 'AC', '%', 'back'].contains(
            text);
        bool isEqual = text == '=';

        return CalcButton(
          text: text,
          color: isEqual ? Colors.orange : (isOperator ? Colors.black
              .withOpacity(0.06) : Colors.white),
          textColor: isEqual ? Colors.white : Colors.black,
          onTap: () => onButtonPressed(text),
        );
      }).toList(),
    );
  }

}