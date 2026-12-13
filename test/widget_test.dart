import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';
import 'package:flutter/material.dart';

void main() {
  testWidgets('Calculator app displays all calculator sections',
      (tester) async {
    await tester.pumpWidget(CalculatorApp());

    expect(find.text('Calculator'), findsOneWidget);
    expect(find.text('Fibonacci'), findsOneWidget);
    expect(find.text('Power of Two'), findsOneWidget);
    expect(find.text('Add'), findsOneWidget);
    expect(find.text('Substracting'), findsOneWidget);
    expect(find.text('Multiplication'), findsOneWidget);
    expect(find.text('Division'), findsOneWidget);
  });

  testWidgets('Fibonacci section calculates a value', (tester) async {
    await tester.pumpWidget(CalculatorApp());
    await tester.enterText(find.byKey(Key('fib_input')), '7');
    await tester.tap(find.byKey(Key('fib_button')));
    await tester.pump();

    expect(find.text('Result: 13'), findsOneWidget);
  });

  testWidgets('Power of two section calculates a value', (tester) async {
    await tester.pumpWidget(CalculatorApp());
    await tester.enterText(find.byKey(Key('power_input')), '5');
    await tester.tap(find.byKey(Key('power_button')));
    await tester.pump();

    expect(find.text('Result: 32'), findsOneWidget);
  });
}
