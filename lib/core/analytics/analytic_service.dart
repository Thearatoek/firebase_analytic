import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter_analytic/core/analytics/analytic_event.dart';
import 'package:injectable/injectable.dart';
import 'analytics_parameters.dart';

/// Abstract interface for analytics
abstract class IAnalyticsService {
  Future<void> logEvent({
    required String name,
    Map<String, Object>? parameters,
  });

  Future<void> logScreenView({required String screenName, String? screenClass});

  Future<void> setUserId(String? userId);

  Future<void> setUserProperty({required String name, required String? value});

  Future<void> logLogin(String method);

  Future<void> logSignUp(String method);

  Future<void> logButtonClick({
    required String buttonName,
    required String screenName,
  });
}

/// Firebase Analytics implementation
@LazySingleton(as: IAnalyticsService)
class FirebaseAnalyticsService implements IAnalyticsService {
  final FirebaseAnalytics _analytics;

  FirebaseAnalyticsService(this._analytics);

  @override
  Future<void> logEvent({
    required String name,
    Map<String, Object>? parameters,
  }) async {
    try {
      await _analytics.logEvent(name: name, parameters: parameters);
    } catch (e) {
      // Log error but don't crash the app
      print('Analytics Error: $e');
    }
  }

  @override
  Future<void> logScreenView({
    required String screenName,
    String? screenClass,
  }) async {
    await logEvent(
      name: AnalyticsEvents.screenView,
      parameters: {
        AnalyticsParameters.screenName: screenName,
        if (screenClass != null) AnalyticsParameters.screenClass: screenClass,
      },
    );
  }

  @override
  Future<void> setUserId(String? userId) async {
    try {
      await _analytics.setUserId(id: userId);
    } catch (e) {
      print('Analytics Error: $e');
    }
  }

  @override
  Future<void> setUserProperty({
    required String name,
    required String? value,
  }) async {
    try {
      await _analytics.setUserProperty(name: name, value: value);
    } catch (e) {
      print('Analytics Error: $e');
    }
  }

  @override
  Future<void> logLogin(String method) async {
    await _analytics.logLogin(loginMethod: method);
  }

  @override
  Future<void> logSignUp(String method) async {
    await _analytics.logSignUp(signUpMethod: method);
  }

  @override
  Future<void> logButtonClick({
    required String buttonName,
    required String screenName,
  }) async {
    await logEvent(
      name: AnalyticsEvents.buttonClick,
      parameters: {
        AnalyticsParameters.buttonName: buttonName,
        AnalyticsParameters.screenName: screenName,
      },
    );
  }
}
