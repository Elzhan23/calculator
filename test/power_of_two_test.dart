import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('calculates a power of two', (tester) async {
    await tester.pumpWidget(CalculatorApp());
    await tester.enterText(find.byKey(const Key('power_input')), '6');
    await tester.tap(find.byKey(Key('power_button')));
    await tester.pump();
    expect(find.text('Result: 64'), findsOneWidget);
  });
}
