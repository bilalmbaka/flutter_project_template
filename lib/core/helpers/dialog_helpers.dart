import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:wastemonie_mobile_app_v2/core/helpers/helpers.dart';
import 'package:wastemonie_mobile_app_v2/core/style/app_colors.dart';

class GlobalTickerProvider implements TickerProvider {
  static final GlobalTickerProvider _instance =
      GlobalTickerProvider._internal();

  GlobalTickerProvider._internal();

  factory GlobalTickerProvider() => _instance;

  @override
  Ticker createTicker(TickerCallback onTick) => Ticker(onTick);
}

class DialogHelpers<T> {
  static Future<T?> showAppBottomSheet<T>({
    required BuildContext context,
    required Widget child,
    bool isScrollControlled = true,
    bool isDismissible = true,
    bool enableDrag = true,
    Color backgroundColor = AppColors.transparent,
    int animationDuration = 0,
    double? elevation = 0,
    double? borderRadius,
    ShapeBorder? shape,
  }) async {
    return await showModalBottomSheet<T?>(
      context: context,
      backgroundColor: backgroundColor,
      isScrollControlled: isScrollControlled,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      elevation: elevation,
      shape: shape ??
          (borderRadius != null
              ? RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(borderRadius),
                )
              : null),
      transitionAnimationController: AnimationController(
        vsync: GlobalTickerProvider(),
        duration: Duration(milliseconds: animationDuration),
      ),
      builder: (context) => child,
    );
  }

  static Future<T?> showAppDialog<T>({
    required BuildContext context,
    required Widget child,
    bool dismissible = true,
  }) async {
    return await showAdaptiveDialog<T?>(
      context: context,
      barrierDismissible: dismissible,
      builder: (context) => child,
    );
  }

  static Future<void> showAppDatePicker({
    required BuildContext context,
    required Function(DateTime newDate) onDateTimeChanged,
    required DateTime initialDate,
    required DateTime firstDate,
    required DateTime lastDate,
  }) async {
    if (Platform.isIOS) {
      await showCupertinoModalPopup(
        context: context,
        builder: (context) => Container(
          padding: AppHelpers.defaultPadding(
            context: context,
            left: 0,
            right: 0,
          ),
          height: 200,
          width: double.infinity,
          child: CupertinoDatePicker(
            initialDateTime: initialDate,
            minimumDate: firstDate,
            maximumDate: lastDate,
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            mode: CupertinoDatePickerMode.date,
            use24hFormat: true,
            showDayOfWeek: false,
            onDateTimeChanged: onDateTimeChanged,
          ),
        ),
      );
    } else {
      final date = await showDatePicker(
        context: context,
        initialDate: initialDate,
        firstDate: firstDate,
        lastDate: lastDate,
        initialDatePickerMode: DatePickerMode.year,
      );

      if (date != null) {
        onDateTimeChanged(date);
      }
    }
  }

  static Future<void> showAppTimePicker({
    required BuildContext context,
    required Function(TimeOfDay newTime) onTimeChanged,
    required TimeOfDay initialTime,
  }) async {
    if (Platform.isIOS) {
      await showCupertinoModalPopup(
        context: context,
        builder: (context) => CupertinoDatePicker(
          mode: CupertinoDatePickerMode.time,
          use24hFormat: true,
          showDayOfWeek: false,
          onDateTimeChanged: (DateTime date) {
            onTimeChanged(TimeOfDay(hour: date.hour, minute: date.minute));
          },
        ),
      );
    } else {
      final time = await showTimePicker(
        context: context,
        initialTime: initialTime,
      );

      if (time != null) {
        onTimeChanged(time);
      }
    }
  }
}
