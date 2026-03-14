import 'package:auto_route/auto_route.dart';
import 'package:injectable/injectable.dart';

// ignore: directives_ordering
import 'app_router.gr.dart';
export 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Page,Route')
@singleton
class AppRouter extends RootStackRouter {
  AppRouter() : super();

  @override
  List<AutoRoute> get routes => [
    AutoRoute(
      path: '/',
      page: MainShellRoute.page,
      initial: true,
      children: [
        AutoRoute(page: HomeRoute.page, path: '', initial: true),
        AutoRoute(page: PlannerRoute.page, path: 'planner'),
        AutoRoute(page: CoachRoute.page, path: 'coach'),
        AutoRoute(page: ProfileRoute.page, path: 'profile'),
      ],
    ),
    AutoRoute(page: AddTaskRoute.page, path: '/add-task'),
    AutoRoute(page: FocusRoute.page, path: '/focus'),
    AutoRoute(page: OnboardingRoute.page, path: '/onboarding'),
    AutoRoute(page: PaywallRoute.page, path: '/paywall'),
    AutoRoute(page: TasksStoryRoute.page, path: '/tasks-story'),
    AutoRoute(page: FocusIntentionRoute.page, path: '/focus-intention'),
    AutoRoute(page: FocusReflectionRoute.page, path: '/focus-reflection'),
    AutoRoute(page: DayRangeSetupRoute.page, path: '/day-range-setup'),
  ];
}
