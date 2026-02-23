import 'package:flutter/services.dart';

class LowerCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final lowercaseText = newValue.text.toLowerCase();

    return TextEditingValue(
      text: lowercaseText,
      selection: TextSelection.collapsed(offset: lowercaseText.length),
    );
  }
}
