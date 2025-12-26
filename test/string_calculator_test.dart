import 'package:flutter_test/flutter_test.dart';
import '../lib/string_calculator.dart';

void main() {
  test('returns 0 for empty string', () {
    expect(StringCalculator.add(""), 0);
  });

  test('returns number for single input', () {
    expect(StringCalculator.add("1"), 1);
  });

  test('returns sum of two comma separated numbers', () {
    expect(StringCalculator.add("1,2"), 3);
  });

  test('returns sum of multiple numbers', () {
    expect(StringCalculator.add("1,2,3,4"), 10);
  });

  test('supports new line as delimiter', () {
    expect(StringCalculator.add("1\n2,3"), 6);
  });

  test('supports custom delimiter', () {
    expect(StringCalculator.add("//;\n1;2"), 3);
  });

  test('throws exception for negative numbers', () {
    expect(
      () => StringCalculator.add("1,-2,3"),
      throwsException,
    );
  });
  
}
