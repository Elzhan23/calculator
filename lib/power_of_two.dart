import 'package:flutter/material.dart';
import 'package:flutter_application_1/calculator.dart';

class PowerOfTwo extends StatefulWidget {
  final Calculator calculator;

  PowerOfTwo({super.key, required this.calculator});

  @override
  State<PowerOfTwo> createState() => _PowerOfTwoState();
}

class _PowerOfTwoState extends State<PowerOfTwo> {
  final TextEditingController _controller = TextEditingController();
  String _result = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  int powerOfTwo(int exponent) {
    if (exponent < 0 || exponent > 30) {
      throw ArgumentError('Exponent must be between 0 and 30');
    }
    return 1 << exponent;
  }

  void _calculate() {
    final exponent = int.tryParse(_controller.text);
    setState(() {
      if (exponent == null || exponent < 0 || exponent > 30) {
        _result = 'Enter an integer from 0 to 30';
      } else {
        _result = powerOfTwo(exponent).toString();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Екінің дәрежесі', style: TextStyle(fontSize: 20)),
        TextField(
          key: Key('power_input'),
          controller: _controller,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(hintText: 'Enter exponent'),
        ),
        ElevatedButton(
          key: Key('power_button'),
          onPressed: _calculate,
          child: Text('Calculate Power of Two'),
        ),
        Text('Result: $_result', key: Key('power_result')),
      ],
    );
  }
}
