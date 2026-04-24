import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:injectable/injectable.dart';
import '../injection/injection.dart';
import 'analytics_events.dart';

@singleton
class AnalyticsService {
  FirebaseAnalytics? _analytics;
  FirebaseAuth? _auth;
  final NavigatorObserver routeObserver = _AnalyticsRouteObserver();
  bool _initialized = false;

  AnalyticsService() {
    try {
      _analytics = FirebaseAnalytics.instance;
    } on FirebaseException catch (e) {
      // Allows widget tests / early startup to run without Firebase.initializeApp().
      debugPrint('Analytics disabled (Firebase not ready): ${e.code}');
      _analytics = null;
    } catch (e) {
      debugPrint('Analytics disabled (unexpected): $e');
      _analytics = null;
    }

    try {
      _auth = FirebaseAuth.instance;
    } on FirebaseException catch (e) {
      debugPrint('Auth not ready (Firebase not ready): ${e.code}');
      _auth = null;
    } catch (e) {
      debugPrint('Auth not ready (unexpected): $e');
      _auth = null;
    }
  }

  bool get isInitialized => _initialized;

  Future<void> initialize() async {
    if (_initialized) {
      return;
    }

    final analytics = _analytics;
    if (analytics == null) {
      _initialized = true;
      return;
    }

    try {
      await analytics.setAnalyticsCollectionEnabled(true);
      await syncUserId();
      await analytics.logAppOpen();
      await logEvent(
        name: AnalyticsEvents.appOpened,
        parameters: {AnalyticsParams.source: AnalyticsParams.startup},
      );
      _initialized = true;
    } catch (e) {
      debugPrint('Analytics initialization error: $e');
      rethrow;
    }
  }

  Future<void> logEvent({
    required String name,
    Map<String, Object>? parameters,
  }) async {
    final analytics = _analytics;
    if (analytics == null) return;
    final mergedParams = <String, Object>{...?parameters};
    final userId = _auth?.currentUser?.uid;
    if (userId != null && userId.isNotEmpty) {
      mergedParams[AnalyticsParams.userId] = userId;
    }
    await analytics.logEvent(
      name: name,
      parameters: mergedParams.isEmpty ? null : mergedParams,
    );
  }

  Future<void> syncUserId() async {
    final analytics = _analytics;
    if (analytics == null) return;
    final userId = _auth?.currentUser?.uid;
    await analytics.setUserId(id: userId);
  }
}

class _AnalyticsRouteObserver extends NavigatorObserver {
  String _resolveRouteName(Route<dynamic>? route) {
    final name = route?.settings.name;
    if (name != null && name.isNotEmpty) {
      return name;
    }
    return route.runtimeType.toString();
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    final analyticsService = getIt<AnalyticsService>();
    final routeName = _resolveRouteName(route);
    if (route is PopupRoute<dynamic>) {
      return;
    }
    analyticsService.logEvent(
      name: AnalyticsEvents.screenOpened,
      parameters: {AnalyticsParams.screenName: routeName},
    );
  }
}
