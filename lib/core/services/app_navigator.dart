import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

import 'package:alevi/presentation/navigation/app_router.dart';

@singleton
class AppNavigator {
  final AppRouter _router;

  const AppNavigator(this._router);

  RootStackRouter get router => _router;

  RouterConfig<UrlState> get config => _router.config();

  BuildContext? get context => _router.navigatorKey.currentContext;

  String get currentPath => _router.currentPath;

  Future<bool> pop<T extends Object?>({T? result}) {
    return _router.maybePop(result);
  }

  void popUntilRoot() {
    _router.popUntilRoot();
  }

  Future<void> popUntilRouteWithName(String routeName) async {
    _router.popUntilRouteWithName(routeName);
  }

  Future<T?> push<T extends Object?>(
    PageRouteInfo route, {
    OnNavigationFailure? onFailure,
  }) {
    return _router.push(route, onFailure: onFailure);
  }

  Future<void> navigate(PageRouteInfo route, {OnNavigationFailure? onFailure}) {
    return _router.navigate(route, onFailure: onFailure);
  }

  Future<void> navigateNamed<T extends Object?>(
    String path, {
    OnNavigationFailure? onFailure,
  }) {
    return _router.navigateNamed(path, onFailure: onFailure);
  }

  Future<void> pushAndPopAll(
    PageRouteInfo route, {
    OnNavigationFailure? onFailure,
  }) {
    return _router.replaceAll([route], onFailure: onFailure);
  }

  Future<void> navigateToHome({OnNavigationFailure? onFailure}) {
    return _router.replaceAll([
      MainShellRoute(children: [HomeRoute()]),
    ], onFailure: onFailure);
  }

  Future<T?> replace<T extends Object?>(
    PageRouteInfo route, {
    OnNavigationFailure? onFailure,
  }) {
    return _router.replace(route, onFailure: onFailure);
  }

  void popUntil(RoutePredicate predicate) {
    _router.popUntil(predicate);
  }

  bool canPop({
    bool ignoreChildRoutes = false,
    bool ignoreParentRoutes = false,
    bool ignorePagelessRoutes = false,
  }) {
    return _router.canPop(
      ignoreChildRoutes: ignoreChildRoutes,
      ignoreParentRoutes: ignoreParentRoutes,
      ignorePagelessRoutes: ignorePagelessRoutes,
    );
  }
}
