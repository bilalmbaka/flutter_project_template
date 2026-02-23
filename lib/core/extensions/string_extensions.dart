import 'package:flutter/material.dart';

extension StringExtensions on String {
  String plural(int number) {
    if (number > 1) return "${this}s";

    return this;
  }
}

extension CurrencyStringExtensions on String {
  Text shrinkDecimalDigits({
    TextStyle? textStyle,
    double koboSizeFactor = 0.7,
  }) {
    final parts = split('.');

    if (parts.length > 1) {
      return Text.rich(
        textAlign: TextAlign.center,
        TextSpan(
          text: parts[0],
          style: textStyle,
          children: [
            TextSpan(
              text: ".",
              style: textStyle?.copyWith(
                fontSize: (textStyle.fontSize ?? 36) * koboSizeFactor,
              ),
            ),
            // Display kobo part (smaller)
            TextSpan(
              text: parts[1],
              style: textStyle?.copyWith(
                textBaseline: TextBaseline.alphabetic,
                fontSize: (textStyle.fontSize ?? 36) * koboSizeFactor,
              ),
            ),
          ],
        ),
      );
    } else {
      return Text(this, style: textStyle);
    }
  }
}
