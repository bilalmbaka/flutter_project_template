import 'package:flutter/material.dart';

class ErrorHandler {
  ///Returns a user friendly error.
  ///this should be the final stop for all error that will be
  ///displayed to the user.
  static String handleError({
    required BuildContext context,
    required Object error,
    StackTrace? stackTrace,
  }) {
    return "something went wrong";
  }
}
