// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:alevi/presentation/navigation/main_shell_page.dart' as _i8;
import 'package:alevi/presentation/screens/add_task_page.dart' as _i1;
import 'package:alevi/presentation/screens/coach_page.dart' as _i2;
import 'package:alevi/presentation/screens/day_range_setup_page.dart' as _i3;
import 'package:alevi/presentation/screens/focus_intention_page.dart' as _i4;
import 'package:alevi/presentation/screens/focus_page.dart' as _i5;
import 'package:alevi/presentation/screens/focus_reflection_page.dart' as _i6;
import 'package:alevi/presentation/screens/home_page.dart' as _i7;
import 'package:alevi/presentation/screens/onboarding_page.dart' as _i9;
import 'package:alevi/presentation/screens/paywall_page.dart' as _i10;
import 'package:alevi/presentation/screens/planner_page.dart' as _i11;
import 'package:alevi/presentation/screens/profile_page.dart' as _i12;
import 'package:alevi/presentation/screens/tasks_story_page.dart' as _i13;
import 'package:auto_route/auto_route.dart' as _i14;
import 'package:flutter/material.dart' as _i15;

/// generated route for
/// [_i1.AddTaskPage]
class AddTaskRoute extends _i14.PageRouteInfo<AddTaskRouteArgs> {
  AddTaskRoute({
    _i15.Key? key,
    DateTime? initialDate,
    int? initialHour,
    List<_i14.PageRouteInfo>? children,
  }) : super(
         AddTaskRoute.name,
         args: AddTaskRouteArgs(
           key: key,
           initialDate: initialDate,
           initialHour: initialHour,
         ),
         initialChildren: children,
       );

  static const String name = 'AddTaskRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AddTaskRouteArgs>(
        orElse: () => const AddTaskRouteArgs(),
      );
      return _i1.AddTaskPage(
        key: args.key,
        initialDate: args.initialDate,
        initialHour: args.initialHour,
      );
    },
  );
}

class AddTaskRouteArgs {
  const AddTaskRouteArgs({this.key, this.initialDate, this.initialHour});

  final _i15.Key? key;

  final DateTime? initialDate;

  final int? initialHour;

  @override
  String toString() {
    return 'AddTaskRouteArgs{key: $key, initialDate: $initialDate, initialHour: $initialHour}';
  }
}

/// generated route for
/// [_i2.CoachPage]
class CoachRoute extends _i14.PageRouteInfo<void> {
  const CoachRoute({List<_i14.PageRouteInfo>? children})
    : super(CoachRoute.name, initialChildren: children);

  static const String name = 'CoachRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i2.CoachPage();
    },
  );
}

/// generated route for
/// [_i3.DayRangeSetupPage]
class DayRangeSetupRoute extends _i14.PageRouteInfo<DayRangeSetupRouteArgs> {
  DayRangeSetupRoute({
    _i15.Key? key,
    bool isInitialSetup = false,
    List<_i14.PageRouteInfo>? children,
  }) : super(
         DayRangeSetupRoute.name,
         args: DayRangeSetupRouteArgs(key: key, isInitialSetup: isInitialSetup),
         initialChildren: children,
       );

  static const String name = 'DayRangeSetupRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<DayRangeSetupRouteArgs>(
        orElse: () => const DayRangeSetupRouteArgs(),
      );
      return _i3.DayRangeSetupPage(
        key: args.key,
        isInitialSetup: args.isInitialSetup,
      );
    },
  );
}

class DayRangeSetupRouteArgs {
  const DayRangeSetupRouteArgs({this.key, this.isInitialSetup = false});

  final _i15.Key? key;

  final bool isInitialSetup;

  @override
  String toString() {
    return 'DayRangeSetupRouteArgs{key: $key, isInitialSetup: $isInitialSetup}';
  }
}

/// generated route for
/// [_i4.FocusIntentionPage]
class FocusIntentionRoute extends _i14.PageRouteInfo<FocusIntentionRouteArgs> {
  FocusIntentionRoute({
    _i15.Key? key,
    required dynamic Function(String) onConfirm,
    required _i15.VoidCallback onCancel,
    List<_i14.PageRouteInfo>? children,
  }) : super(
         FocusIntentionRoute.name,
         args: FocusIntentionRouteArgs(
           key: key,
           onConfirm: onConfirm,
           onCancel: onCancel,
         ),
         initialChildren: children,
       );

  static const String name = 'FocusIntentionRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<FocusIntentionRouteArgs>();
      return _i4.FocusIntentionPage(
        key: args.key,
        onConfirm: args.onConfirm,
        onCancel: args.onCancel,
      );
    },
  );
}

class FocusIntentionRouteArgs {
  const FocusIntentionRouteArgs({
    this.key,
    required this.onConfirm,
    required this.onCancel,
  });

  final _i15.Key? key;

  final dynamic Function(String) onConfirm;

  final _i15.VoidCallback onCancel;

  @override
  String toString() {
    return 'FocusIntentionRouteArgs{key: $key, onConfirm: $onConfirm, onCancel: $onCancel}';
  }
}

/// generated route for
/// [_i5.FocusPage]
class FocusRoute extends _i14.PageRouteInfo<void> {
  const FocusRoute({List<_i14.PageRouteInfo>? children})
    : super(FocusRoute.name, initialChildren: children);

  static const String name = 'FocusRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i5.FocusPage();
    },
  );
}

/// generated route for
/// [_i6.FocusReflectionPage]
class FocusReflectionRoute
    extends _i14.PageRouteInfo<FocusReflectionRouteArgs> {
  FocusReflectionRoute({
    _i15.Key? key,
    required String intention,
    required dynamic Function(String) onConfirm,
    List<_i14.PageRouteInfo>? children,
  }) : super(
         FocusReflectionRoute.name,
         args: FocusReflectionRouteArgs(
           key: key,
           intention: intention,
           onConfirm: onConfirm,
         ),
         initialChildren: children,
       );

  static const String name = 'FocusReflectionRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<FocusReflectionRouteArgs>();
      return _i6.FocusReflectionPage(
        key: args.key,
        intention: args.intention,
        onConfirm: args.onConfirm,
      );
    },
  );
}

class FocusReflectionRouteArgs {
  const FocusReflectionRouteArgs({
    this.key,
    required this.intention,
    required this.onConfirm,
  });

  final _i15.Key? key;

  final String intention;

  final dynamic Function(String) onConfirm;

  @override
  String toString() {
    return 'FocusReflectionRouteArgs{key: $key, intention: $intention, onConfirm: $onConfirm}';
  }
}

/// generated route for
/// [_i7.HomePage]
class HomeRoute extends _i14.PageRouteInfo<HomeRouteArgs> {
  HomeRoute({_i15.Key? key, List<_i14.PageRouteInfo>? children})
    : super(
        HomeRoute.name,
        args: HomeRouteArgs(key: key),
        initialChildren: children,
      );

  static const String name = 'HomeRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<HomeRouteArgs>(
        orElse: () => const HomeRouteArgs(),
      );
      return _i7.HomePage(key: args.key);
    },
  );
}

class HomeRouteArgs {
  const HomeRouteArgs({this.key});

  final _i15.Key? key;

  @override
  String toString() {
    return 'HomeRouteArgs{key: $key}';
  }
}

/// generated route for
/// [_i8.MainShellPage]
class MainShellRoute extends _i14.PageRouteInfo<void> {
  const MainShellRoute({List<_i14.PageRouteInfo>? children})
    : super(MainShellRoute.name, initialChildren: children);

  static const String name = 'MainShellRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i8.MainShellPage();
    },
  );
}

/// generated route for
/// [_i9.OnboardingPage]
class OnboardingRoute extends _i14.PageRouteInfo<void> {
  const OnboardingRoute({List<_i14.PageRouteInfo>? children})
    : super(OnboardingRoute.name, initialChildren: children);

  static const String name = 'OnboardingRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i9.OnboardingPage();
    },
  );
}

/// generated route for
/// [_i10.PaywallPage]
class PaywallRoute extends _i14.PageRouteInfo<void> {
  const PaywallRoute({List<_i14.PageRouteInfo>? children})
    : super(PaywallRoute.name, initialChildren: children);

  static const String name = 'PaywallRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i10.PaywallPage();
    },
  );
}

/// generated route for
/// [_i11.PlannerPage]
class PlannerRoute extends _i14.PageRouteInfo<PlannerRouteArgs> {
  PlannerRoute({_i15.Key? key, List<_i14.PageRouteInfo>? children})
    : super(
        PlannerRoute.name,
        args: PlannerRouteArgs(key: key),
        initialChildren: children,
      );

  static const String name = 'PlannerRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PlannerRouteArgs>(
        orElse: () => const PlannerRouteArgs(),
      );
      return _i11.PlannerPage(key: args.key);
    },
  );
}

class PlannerRouteArgs {
  const PlannerRouteArgs({this.key});

  final _i15.Key? key;

  @override
  String toString() {
    return 'PlannerRouteArgs{key: $key}';
  }
}

/// generated route for
/// [_i12.ProfilePage]
class ProfileRoute extends _i14.PageRouteInfo<void> {
  const ProfileRoute({List<_i14.PageRouteInfo>? children})
    : super(ProfileRoute.name, initialChildren: children);

  static const String name = 'ProfileRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i12.ProfilePage();
    },
  );
}

/// generated route for
/// [_i13.TasksStoryPage]
class TasksStoryRoute extends _i14.PageRouteInfo<void> {
  const TasksStoryRoute({List<_i14.PageRouteInfo>? children})
    : super(TasksStoryRoute.name, initialChildren: children);

  static const String name = 'TasksStoryRoute';

  static _i14.PageInfo page = _i14.PageInfo(
    name,
    builder: (data) {
      return const _i13.TasksStoryPage();
    },
  );
}
