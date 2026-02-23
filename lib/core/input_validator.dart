import 'package:flutter/material.dart';

class FormValidator {
  static String? validateEmptyField({
    required String? str,
    required BuildContext context,
  }) {
    if (str == null || str.trim().isEmpty) {
      return "Field cannot be empty";
    } else {
      return null;
    }
  }

  static String? validateSignUpPasswordField({
    required String? str,
    required BuildContext context,
  }) {
    final emptyField = validateEmptyField(str: str, context: context);

    if (emptyField != null) {
      return emptyField;
    }

    String password = str!.trim();

    if (str.trim().length < 5 ||
        !password.contains(RegExp(r'[A-Z]')) ||
        !password.contains(RegExp(r'[a-z]')) ||
        !password.contains(RegExp(r'[0-9]')) ||
        !password.contains(RegExp(r'[!@#\$%\^&\*\(\)_\+\-=\[\]\{\};:,.<>?]'))) {
      return "In secure password";
    }

    return null;
  }

  static String? validateEmail({
    required String? str,
    required BuildContext context,
  }) {
    final emptyField = validateEmptyField(str: str, context: context);

    if (emptyField != null) {
      return emptyField;
    }

    if (!(RegExp(
      r"^[a-zA-Z\d.a-zA-Z\d.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z\d]+\.[a-zA-Z]+",
    ).hasMatch(str!.trim()))) {
      return "Enter a valid email";
    }

    return null;
  }
}
