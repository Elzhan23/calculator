import 'package:flutter/material.dart';
import 'package:flutter_application_1/calculator.dart';
import 'package:flutter_application_1/fib.dart';
import 'package:flutter_application_1/operation.dart';
import 'package:flutter_application_1/operation_widget.dart';
import 'package:flutter_application_1/power_of_two.dart';

void main() {
  runApp(CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    final calculator = Calculator();
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: Text('Calculator')),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(8.0),
            child: Column(
              children: [
                Fib(calculator: calculator),
                Divider(),
                PowerOfTwo(calculator: calculator),
                Divider(),
                OperationWidget(
                  calculator: calculator,
                  operation: Operation.add,
                ),
                Divider(),
                OperationWidget(
                  calculator: calculator,
                  operation: Operation.substract,
                ),
                Divider(),
                OperationWidget(
                  calculator: calculator,
                  operation: Operation.multiply,
                ),
                Divider(),
                OperationWidget(
                  calculator: calculator,
                  operation: Operation.divide,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
