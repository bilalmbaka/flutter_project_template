import 'package:flutter/material.dart';
import 'package:scaffold/core/helpers/helpers.dart';

class DismissKeyboardWrapper extends StatelessWidget {
  final Widget child;

  const DismissKeyboardWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => AppHelpers.dismissKeyboard(),
      child: child,
    );
  }
}
