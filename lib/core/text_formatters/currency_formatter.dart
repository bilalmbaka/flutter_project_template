import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class CurrencyInputFormatter extends TextInputFormatter {
  final bool matchDecimal;
  final String? currencySymbol;

  CurrencyInputFormatter({
    this.matchDecimal = false,
    this.currencySymbol,
  });

  int _currentCursorPosition = -1;
  int _oldTextLength = -1;

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    _currentCursorPosition = oldValue.selection.extentOffset;
    _oldTextLength = oldValue.text.length;

    // Allow complete clearing
    if (newValue.text.isEmpty) {
      return newValue;
    }

    // Get only digits
    String cleanText = newValue.text.replaceAll(
      RegExp(
        (matchDecimal) ? r'[^0-9.]' : r'[^0-9]',
      ),
      '',
    );

    // Remove leading zeros
    while (cleanText.startsWith('0') && cleanText.length > 1) {
      cleanText = cleanText.substring(1);
    }

    // Don't format if empty after cleaning
    if (cleanText.isEmpty) {
      return const TextEditingValue(
        text: '',
        selection: TextSelection.collapsed(offset: 0),
      );
    }

    // Format with commas (no decimals)
    try {
      if (matchDecimal && cleanText.endsWith('.')) {
        final formatted =
            _formatToInteger(cleanText.substring(0, cleanText.length - 1));

        return formatted.copyWith(
          text: '${formatted.text}.',
          selection: TextSelection.collapsed(
            offset: _calculateCursorPosition('${formatted.text}.'),
          ),
        );
      }

      if (matchDecimal && cleanText.contains('.')) {
        return _formatToDecimal(cleanText);
      }

      return _formatToInteger(cleanText);
    } catch (e) {
      return oldValue; // Return old value if error occurs
    }
  }

  TextEditingValue _formatToInteger(String value) {
    final formatter = NumberFormat('#,###');
    String formatted = '${currencySymbol ?? "₦"} ${formatter.format(
      int.parse(
        value,
      ),
    )}';

    return TextEditingValue(
      text: formatted,
      selection:
          TextSelection.collapsed(offset: _calculateCursorPosition(formatted)),
    );
  }

  TextEditingValue _formatToDecimal(String value) {
    final formatter = NumberFormat('#,###.0#');
    String formatted =
        '${currencySymbol ?? "₦"} ${formatter.format(double.parse(value))}';
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(
        offset: _calculateCursorPosition(formatted),
      ),
    );
  }

  int _calculateCursorPosition(String newText) {
    if (_currentCursorPosition < 0 || _oldTextLength < 0) {
      return newText.length;
    }

    final textChangedLength = newText.length - _oldTextLength;

    //2 adds for the currency symbol and space
    return (_currentCursorPosition + textChangedLength);
  }
}
