import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:rent_pro_own/app/core/core.dart';

void main() {
  group('percentFormatter (P4-5)', () {
    test('accepts empty input', () {
      final formatter = percentFormatter();
      final result = formatter.formatEditUpdate(
        const TextEditingValue(text: ''),
        const TextEditingValue(text: ''),
      );
      expect(result.text, '');
    });

    test('accepts valid percentage', () {
      final formatter = percentFormatter();
      final result = formatter.formatEditUpdate(
        const TextEditingValue(text: ''),
        const TextEditingValue(text: '50'),
      );
      expect(result.text, '50');
    });

    test('rejects value greater than 100', () {
      final formatter = percentFormatter();
      final result = formatter.formatEditUpdate(
        const TextEditingValue(text: '50'),
        const TextEditingValue(text: '101'),
      );
      expect(result.text, '50');
    });

    test('rejects non-numeric input', () {
      final formatter = percentFormatter();
      final result = formatter.formatEditUpdate(
        const TextEditingValue(text: '50'),
        const TextEditingValue(text: 'ab'),
      );
      expect(result.text, '50');
    });

    test('rejects input with more decimals than allowed', () {
      final formatter = percentFormatter(decimalDigits: 2);
      final result = formatter.formatEditUpdate(
        const TextEditingValue(text: ''),
        const TextEditingValue(text: '12.345'),
      );
      expect(result.text, '');
    });
  });
}