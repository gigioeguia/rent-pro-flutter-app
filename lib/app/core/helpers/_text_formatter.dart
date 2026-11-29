import 'package:flutter/services.dart';

class NumberCommaFormatter extends TextInputFormatter {
  NumberCommaFormatter({this.decimalDigits = 2});
  final int decimalDigits;

  @override
  TextEditingValue formatEditUpdate(oldValue, newValue) {
    final cleanText = newValue.text.replaceAll(RegExp(r'[^\d.]'), '');

    final parts = cleanText.split('.');

    if (parts.length > 2 || cleanText.startsWith('.')) {
      return oldValue;
    }

    if (parts.length > 1) {
      parts[1] = parts[1].length > decimalDigits
          ? parts[1].substring(0, decimalDigits)
          : parts[1];
    }

    final formattedText = parts.join('.');
    final thousandSeparatedText = _formatNumber(formattedText);

    return newValue.copyWith(
      text: thousandSeparatedText,
      selection: TextSelection.collapsed(
        offset: thousandSeparatedText.length,
      ),
    );
  }

  String _formatNumber(String text) {
    final regExp = RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))');
    return text.replaceAllMapped(regExp, (match) => '${match[1]},');
  }
}

TextInputFormatter percentFormatter({int decimalDigits = 2}) {
  return TextInputFormatter.withFunction((oldValue, newValue) {
    if (newValue.text.isEmpty) {
      return newValue;
    }

    final regexPattern = RegExp(
      '^([0-9]{1,3})(\\.([0-9]{0,$decimalDigits}))?\$',
    );

    if (!regexPattern.hasMatch(newValue.text)) {
      return oldValue;
    }

    final numericValue = double.tryParse(newValue.text);
    if (numericValue == null || numericValue < 0 || numericValue > 100) {
      return oldValue;
    }

    if (newValue.text.contains('.')) {
      final parts = newValue.text.split('.');
      if (parts.length > 1 && parts[1].length > decimalDigits) {
        final truncatedDecimals = parts[1].substring(0, decimalDigits);
        final truncated = '${parts[0]}.$truncatedDecimals';
        return TextEditingValue(
          text: truncated,
          selection: TextSelection.collapsed(offset: truncated.length),
        );
      }
    }

    return newValue;
  });
}
