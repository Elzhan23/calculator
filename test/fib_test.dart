import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('calculates the Fibonacci number', (tester) async {
    await tester.pumpWidget(CalculatorApp());
    await tester.enterText(find.byKey(Key('fib_input')), '8');
    await tester.tap(find.byKey(Key('fib_button')));
    await tester.pump();
    expect(find.text('Result: 21'), findsOneWidget);
  });
}
