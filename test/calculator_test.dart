import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/calculator.dart';

void main() {
  late Calculator calculator;

  setUp(() => calculator = Calculator());

  test('adds two numbers', () => expect(calculator.add(2, 3), 5));
  test('subtracts two numbers', () => expect(calculator.substract(5, 3), 2));
  test('multiplies two numbers', () => expect(calculator.multiply(2, 3), 6));
  test('divides two numbers', () => expect(calculator.divide(6, 3), 2));
  test('does not divide by zero', () {
    expect(() => calculator.divide(5, 0), throwsArgumentError);
  });
}
