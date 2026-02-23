import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:wastemonie_mobile_app_v2/core/enums/enums.dart';
import 'package:wastemonie_mobile_app_v2/core/style/app_colors.dart';

class AppHelpers {
  static EdgeInsets defaultPadding({
    required BuildContext context,
    double? left,
    double? top,
    double? bottom,
    double? right,
  }) => EdgeInsets.only(
    top: top ?? 20,
    left: left ?? 20,
    right: right ?? 20,
    bottom: MediaQuery.of(context).padding.bottom + (bottom ?? 15),
  );

  static void dismissKeyboard() {
    FocusManager.instance.primaryFocus?.unfocus();
  }

  static double getScreenWidth(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width;
  }

  static double getScreenHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  static bool isLandScape(BuildContext context) =>
      MediaQuery.orientationOf(context) == Orientation.landscape;

  static ScreenSize screenSize(BuildContext context) {
    final width = getScreenWidth(context);

    if (width <= 300) {
      return ScreenSize.small;
    } else if (width > 300 && width <= 400) {
      return ScreenSize.mediumSmall;
    } else if (width > 300 && width <= 600) {
      return ScreenSize.medium;
    } else {
      return ScreenSize.large;
    }
  }

  static void printToLog(String message, {bool isError = true}) {
    final logger = Logger();

    if (isError) {
      logger.e(message);
    } else {
      logger.d(message);
    }
  }

  static bool isDarkMode(BuildContext context) {
    return Theme.brightnessOf(context) == Brightness.dark;
  }

  static bool isAnyFieldEmpty(List<TextEditingController> controllers) {
    return controllers.any((controller) => controller.text.isEmpty);
  }

  static LinearGradient shimmerGradient(BuildContext context) {
    if (AppHelpers.isDarkMode(context)) {
      return LinearGradient(
        colors: [
          AppColors.grey12,
          AppColors.grey,
          AppColors.grey,
          Theme.of(context).scaffoldBackgroundColor,
        ],
      );
    } else {
      return LinearGradient(
        colors: [
          Colors.grey.shade300,
          Colors.grey.shade100,
          Theme.of(context).scaffoldBackgroundColor,
        ],
      );
    }
  }
}
