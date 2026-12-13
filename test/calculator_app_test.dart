import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('shows the calculator app', (tester) async {
    await tester.pumpWidget(CalculatorApp());
    expect(find.text('Calculator'), findsOneWidget);
    expect(find.text('Get Number Info'), findsNWidgets(4));
  });
}
