import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:injectable/injectable.dart';
import '../injection/injection.dart';
import 'analytics_events.dart';

@singleton
class AnalyticsService {
  final FirebaseAnalytics _analytics = FirebaseAnalytics.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final NavigatorObserver routeObserver = _AnalyticsRouteObserver();
  bool _initialized = false;

  bool get isInitialized => _initialized;

  Future<void> initialize() async {
    if (_initialized) {
      return;
    }

    try {
      await _analytics.setAnalyticsCollectionEnabled(true);
      await syncUserId();
      await _analytics.logAppOpen();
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
    final mergedParams = <String, Object>{...?parameters};
    final userId = _auth.currentUser?.uid;
    if (userId != null && userId.isNotEmpty) {
      mergedParams[AnalyticsParams.userId] = userId;
    }
    await _analytics.logEvent(
      name: name,
      parameters: mergedParams.isEmpty ? null : mergedParams,
    );
  }

  Future<void> syncUserId() async {
    final userId = _auth.currentUser?.uid;
    await _analytics.setUserId(id: userId);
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
