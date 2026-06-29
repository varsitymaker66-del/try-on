import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';

class FirebaseConfig {
  static Future<void> initialize() async {
    if (!kDebugMode) {
      await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(true);
      FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterError;
    }

    FirebaseAnalytics.instance.setAnalyticsCollectionEnabled(true);
  }

  static void logEvent(String name, {Map<String, Object>? parameters}) {
    FirebaseAnalytics.instance.logEvent(
      name: name,
      parameters: parameters,
    );
  }

  static void logPageView(String pageName) {
    FirebaseAnalytics.instance.logScreenView(
      screenName: pageName,
    );
  }

  static void recordException(
    Object exception,
    StackTrace stackTrace, {
    String? reason,
  }) {
    FirebaseCrashlytics.instance.recordError(
      exception,
      stackTrace,
      reason: reason,
    );
  }
}
