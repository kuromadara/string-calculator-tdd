import 'package:flutter_test/flutter_test.dart';
import '../lib/string_calculator.dart';

void main() {
  test('returns 0 for empty string', () {
    expect(StringCalculator.add(""), 0);
  });

}
