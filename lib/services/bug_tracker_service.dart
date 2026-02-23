import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:wastemonie_mobile_app_v2/core/helpers/helpers.dart';

class BugTrackerService {
  BugTrackerService._internal();

  static final BugTrackerService _instance = BugTrackerService._internal();

  factory BugTrackerService() => _instance;

  Future<void> init(Widget child) async {
    runApp(child);
  }

  Future<void> addLog({required String log}) async {
    if (!kDebugMode) {
      FirebaseCrashlytics.instance.log(log);
    } else {
      AppHelpers.printToLog('Crashlytics Log: $log', isError: false);
    }
  }

  Future<void> report({
    required Object exception,
    StackTrace? stackTrace,
    String? message,
    bool fatal = false,
  }) async {
    if (!kDebugMode) {
      await FirebaseCrashlytics.instance.recordError(
        exception,
        stackTrace,
        fatal: fatal,
        reason: message,
        printDetails: true,
      );
    } else {
      AppHelpers.printToLog(exception.toString(), isError: true);
    }
  }

  Future<void> reportFlutterError(FlutterErrorDetails errorDetails) async {
    if (!kDebugMode) {
      FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
    } else {
      AppHelpers.printToLog(errorDetails.exception.toString(), isError: true);
    }
  }
}
