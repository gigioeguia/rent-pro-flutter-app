import 'package:flutter_test/flutter_test.dart';

import 'package:rent_pro_own/app/core/core.dart';

void main() {
  group('P5-3 core text formatter', () {
    test('T1 NumberCommaFormatter formats integer with commas', () {
      final formatter = NumberCommaFormatter(decimalDigits: 2);
      final result = formatter.formatEditUpdate(
        const TextEditingValue(text: ''),
        const TextEditingValue(text: '1234567'),
      );
      expect(result.text, '1,234,567');
    });

    test('T2 NumberCommaFormatter limits decimals', () {
      final formatter = NumberCommaFormatter(decimalDigits: 2);
      final result = formatter.formatEditUpdate(
        const TextEditingValue(text: ''),
        const TextEditingValue(text: '12.3456'),
      );
      expect(result.text, '12.34');
    });

    test('T3 NumberCommaFormatter rejects second dot', () {
      final formatter = NumberCommaFormatter(decimalDigits: 2);
      const old = TextEditingValue(text: '12.34');
      final result = formatter.formatEditUpdate(
        old,
        const TextEditingValue(text: '12.34.5'),
      );
      expect(result.text, '12.34');
    });

    test('T4 percentFormatter accepts valid percent', () {
      final formatter = percentFormatter(decimalDigits: 2);
      final result = formatter.formatEditUpdate(
        const TextEditingValue(text: ''),
        const TextEditingValue(text: '50.5'),
      );
      expect(result.text, '50.5');
    });

    test('T5 percentFormatter rejects > 100', () {
      final formatter = percentFormatter(decimalDigits: 2);
      const old = TextEditingValue(text: '50');
      final result = formatter.formatEditUpdate(
        old,
        const TextEditingValue(text: '150'),
      );
      expect(result.text, '50');
    });

    test('T6 percentFormatter empty returns newValue', () {
      final formatter = percentFormatter(decimalDigits: 2);
      final result = formatter.formatEditUpdate(
        const TextEditingValue(text: ''),
        const TextEditingValue(text: ''),
      );
      expect(result.text, '');
    });

    test('T7 percentFormatter truncates decimals', () {
      final formatter = percentFormatter(decimalDigits: 2);
      final result = formatter.formatEditUpdate(
        const TextEditingValue(text: ''),
        const TextEditingValue(text: '12.34'),
      );
      expect(result.text, '12.34');
    });
  });
}