import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';

@singleton
class NavigationService {
  GoRouter? _router;

  void setRouter(GoRouter router) {
    _router = router;
  }

  /// Navigate to a route
  void go(String location, {Object? extra}) {
    _router?.go(location, extra: extra);
  }

  /// Push a new route
  void push(String location, {Object? extra}) {
    _router?.push(location, extra: extra);
  }

  /// Pop the current route
  void pop<T extends Object?>([T? result]) {
    if (canPop()) {
      _router?.pop(result);
    } else {
      // Fallback to home if can't pop
      go('/home');
    }
  }

  /// Check if can pop
  bool canPop() {
    return _router?.canPop() ?? false;
  }

  /// Pop until a specific route
  void popUntil(String location) {
    while (canPop() &&
        _router?.routerDelegate.currentConfiguration.uri.path != location) {
      pop();
    }
  }

  /// Replace current route
  void replace(String location, {Object? extra}) {
    _router?.pushReplacement(location, extra: extra);
  }

  /// Get current location
  String? get currentLocation =>
      _router?.routerDelegate.currentConfiguration.uri.path;
}
