import 'package:firebase_analytics/firebase_analytics.dart';

class AnalyticsService {
  final FirebaseAnalytics _analytics = FirebaseAnalytics.instance;

  bool _isUserIdSet = false;

  get isUserIdSet => _isUserIdSet;

  Future<void> logEvent({
    required String eventName,
    Map<String, Object>? parameters,
  }) async {
    try {
      await _analytics.logEvent(name: eventName, parameters: parameters);
    } catch (e) {
      //
    }
  }

  Future<void> setUserId(String? userId) async {
    try {
      if (_isUserIdSet || userId == null) return;

      await _analytics.setUserId(id: userId);

      _isUserIdSet = true;
    } catch (e) {
      //
    }
  }

  Future<void> clearUserId() async {
    try {
      await _analytics.setUserId(id: null);
      _isUserIdSet = false;
    } catch (e) {
      //
    }
  }
}
