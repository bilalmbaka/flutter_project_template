import 'dart:async';
import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:wastemonie_mobile_app_v2/data/models/push_notification_model.dart';

// Port name for isolate communication
@pragma('vm:entry-point')
const String _kPortName = 'notification_background_port';

@pragma('vm:entry-point')
final pushNotificationStream =
    StreamController<PushNotificationModel>.broadcast();

abstract class FcmService {
  Future<void> requestPermission();

  Future<String?> fetchToken();

  void initializeListeners();

  void reset();
}

class IFcmService implements FcmService {
  final _firebaseMessaging = FirebaseMessaging.instance;

  StreamSubscription<RemoteMessage>? _onMessageSub;

  @override
  Future<void> requestPermission() async {
    try {
      await _firebaseMessaging.requestPermission(
        alert: true,
        announcement: false,
        badge: true,
        carPlay: false,
        criticalAlert: false,
        provisional: false,
        sound: true,
      );
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<String?> fetchToken() async {
    try {
      if (Platform.isIOS) {
        String? apnsToken = await _firebaseMessaging.getAPNSToken();
        if (apnsToken == null) {
          return throw Exception('Failed to get APNS token');
        }
      }

      final token = await _firebaseMessaging.getToken();

      if (token == null) {
        return throw Exception('Failed to get FCM token token is null');
      }

      return token;
    } catch (e) {
      return null;
    }
  }

  Future<void> _onAppLaunch() async {
    final initialMessage = await _firebaseMessaging.getInitialMessage();

    if (initialMessage?.data != null) {}
  }

  void _foreGroundListener() {
    _onMessageSub = FirebaseMessaging.onMessage.listen((message) async {
      _onMessage(message);

      // final localNotificationService = ILocalNotificationService();

      // // Show local notification when app is in foreground
      // await localNotificationService.show(
      //   title: message.notification?.title ?? '',
      //   body: message.notification?.body ?? '',
      //   payload: message.data.isNotEmpty ? jsonEncode(message.data) : null,
      //   id: localNotificationService.incrementLastId(),
      //   channelId: AppConstants.highPriorityChannelId,
      //   channelName: AppConstants.hightPriorityChannelName,
      // );
    });
  }

  void _backgroundListener() {
    try {
      FirebaseMessaging.onBackgroundMessage(_onMessage);
    } catch (e) {
      //
    }
  }

  @override
  void initializeListeners() async {
    await _onAppLaunch();
    _foreGroundListener();
    _backgroundListener();
  }

  @override
  void reset() {
    _onMessageSub?.cancel();
    _onMessageSub = null;
  }
}

@pragma('vm:entry-point')
Future<void> _onMessage(RemoteMessage message) async {
  if (message.notification == null) {
    return;
  }
}
