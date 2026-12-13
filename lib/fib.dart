import 'package:flutter/material.dart';
import 'package:flutter_application_1/calculator.dart';

class Fib extends StatefulWidget {
  final Calculator calculator;

  Fib({super.key, required this.calculator});

  @override
  State<Fib> createState() => _FibState();
}

class _FibState extends State<Fib> {
  final TextEditingController _controller = TextEditingController();
  String _result = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  int fibonacci(int n) {
    if (n < 0) throw ArgumentError('Number must not be negative');
    if (n < 2) return n;
    var previous = 0;
    var current = 1;
    for (var i = 2; i <= n; i++) {
      final next = previous + current;
      previous = current;
      current = next;
    }
    return current;
  }

  void _calculate() {
    final number = int.tryParse(_controller.text);
    setState(() {
      if (number == null || number < 0 || number > 92) {
        _result = 'Enter an integer from 0 to 92';
      } else {
        _result = fibonacci(number).toString();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Фибоначчи сандары', style: TextStyle(fontSize: 20)),
        TextField(
          key: Key('fib_input'),
          controller: _controller,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(hintText: 'Enter position'),
        ),
        ElevatedButton(
          key: Key('fib_button'),
          onPressed: _calculate,
          child: Text('Calculate Fibonacci'),
        ),
        Text('Result: $_result', key: Key('fib_result')),
      ],
    );
  }
}
