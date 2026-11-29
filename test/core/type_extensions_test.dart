import 'package:flutter_test/flutter_test.dart';

import 'package:rent_pro_own/app/core/core.dart';
import 'package:rent_pro_own/app/services/services.dart';

void main() {
  group('P5-3 core type extensions', () {
    test('T1 num commaSeparated', () {
      expect(1234.5.commaSeparated(decimalDigits: 2), contains('1,234'));
    });

    test('T2 num compactNumber', () {
      expect(1234.compactNumber(), isNotEmpty);
    });

    test('T3 num quickCurrency uses symbol', () {
      CurrencyService.updateSymbol('\$');
      expect(10.quickCurrency(decimalDigits: 2), contains('\$'));
    });

    test('T4 DateTime formatDate', () {
      final dt = DateTime(2024, 5, 10);
      expect(dt.formatDate(), '10 May 2024');
    });

    test('T5 DateTime formatChatTimestamp today', () {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day, 9, 30);
      expect(today.formatChatTimestamp(), contains(':'));
    });

    test('T6 String plainNumber', () {
      expect('1,234.5'.plainNumber, 1234.5);
    });

    test('T7 String obscure from end', () {
      expect('123456'.obscure(length: 2), '****56');
    });

    test('T8 String obscure from start', () {
      expect('123456'.obscure(length: 2, fromEnd: false), '****12');
    });

    test('T9 Iterable removeWhereX', () {
      final result = [1, 2, 3].removeWhereX((e) => e == 2).toList();
      expect(result, [1, 3]);
    });
  });
}