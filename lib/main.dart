import 'dart:async';
import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:shimmer/main.dart';
import 'package:timezone/data/latest_10y.dart';
import 'package:timezone/timezone.dart';
import 'package:wastemonie_mobile_app_v2/core/helpers/app_configuation.dart';
import 'package:wastemonie_mobile_app_v2/services/bug_tracker_service.dart';

void main() async {
  final bugTrackingService = BugTrackerService();

  await runZonedGuarded<Future<void>>(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      appConfiguration.value.setup();

      initializeTimeZones();
      final localTz = await FlutterTimezone.getLocalTimezone();
      final location = getLocation(localTz.identifier);
      setLocalLocation(location);

      // await Firebase.initializeApp(
      //   options: DefaultFirebaseOptions.currentPlatform,
      // );

      await bugTrackingService.init(const ProviderScope(child: MyApp()));
    },
    (error, stacktrace) async {
      await bugTrackingService.report(exception: error, stackTrace: stacktrace);
    },
  );

  FlutterError.onError = (FlutterErrorDetails details) async {
    await bugTrackingService.reportFlutterError(details);
  };
}
