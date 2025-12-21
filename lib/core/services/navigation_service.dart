import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';

@singleton
class NavigationService {
  GoRouter? _router;

  void setRouter(GoRouter router) {
    _router = router;
  }

  void go(String location, {Object? extra}) {
    _router?.go(location, extra: extra);
  }

  Future<T?> push<T extends Object?>(String location, {Object? extra}) {
    return _router?.push<T>(location, extra: extra) ?? Future<T?>.value(null);
  }

  void pop<T extends Object?>([T? result]) {
    if (canPop()) {
      _router?.pop(result);
    } else {
      go('/home');
    }
  }

  bool canPop() {
    return _router?.canPop() ?? false;
  }

  void popUntil(String location) {
    while (canPop() &&
        _router?.routerDelegate.currentConfiguration.uri.path != location) {
      pop();
    }
  }

  void replace(String location, {Object? extra}) {
    _router?.pushReplacement(location, extra: extra);
  }

  String? get currentLocation =>
      _router?.routerDelegate.currentConfiguration.uri.path;
}
