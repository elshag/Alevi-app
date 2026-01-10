import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/utils/localization_extension.dart';
import '../screens/home_screen.dart';
import '../screens/add_task_screen.dart';
import '../screens/coach_screen.dart';
import '../screens/focus_screen.dart';
import '../screens/planner_screen.dart';
import '../screens/login_screen.dart';
import '../screens/register_screen.dart';
import '../screens/forgot_password_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/tasks_story_screen.dart';
import '../screens/onboarding_screen.dart';
import '../screens/paywall_screen.dart';
import '../screens/focus_intention_screen.dart';
import '../screens/focus_reflection_screen.dart';
import '../screens/day_range_setup_screen.dart';
import '../../core/injection/injection.dart';
import '../../core/services/navigation_service.dart';
import '../../core/constants/app_routes.dart';
import '../../domain/stores/task_store.dart';
import '../../domain/stores/coach_store.dart';
import '../../domain/stores/focus_store.dart';
import '../../domain/stores/planner_store.dart';
import '../../domain/stores/auth_store.dart';
import '../widgets/custom_icons.dart';
import '../theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import 'package:flutter_mobx/flutter_mobx.dart';

class AppRouter {
  AppRouter();

  GoRouter get router => _router;

  late final GoRouter _router = GoRouter(
    initialLocation: AppRoutes.initial,
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          return MainShell(child: child, currentLocation: state.uri.path);
        },
        routes: [
          GoRoute(
            path: AppRoutes.home,
            pageBuilder: (context, state) => _buildScaleFadePage(
              state: state,
              child: HomeScreen(taskStore: getIt<TaskStore>()),
            ),
          ),
          GoRoute(
            path: AppRoutes.planner,
            pageBuilder: (context, state) => _buildScaleFadePage(
              state: state,
              child: PlannerScreen(plannerStore: getIt<PlannerStore>()),
            ),
          ),
          GoRoute(
            path: AppRoutes.coach,
            pageBuilder: (context, state) => _buildScaleFadePage(
              state: state,
              child: CoachScreen(coachStore: getIt<CoachStore>()),
            ),
          ),
          GoRoute(
            path: AppRoutes.profile,
            pageBuilder: (context, state) =>
                _buildScaleFadePage(state: state, child: const ProfileScreen()),
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.addTask,
        pageBuilder: (context, state) => _buildModalScalePage(
          state: state,
          child: AddTaskScreen(taskStore: getIt<TaskStore>()),
        ),
      ),
      GoRoute(
        path: AppRoutes.focus,
        pageBuilder: (context, state) => _buildModalScalePage(
          state: state,
          child: FocusScreen(focusStore: getIt<FocusStore>()),
        ),
      ),
      GoRoute(
        path: AppRoutes.login,
        pageBuilder: (context, state) =>
            _buildModalScalePage(state: state, child: const LoginScreen()),
      ),
      GoRoute(
        path: AppRoutes.register,
        pageBuilder: (context, state) =>
            _buildModalScalePage(state: state, child: const RegisterScreen()),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        pageBuilder: (context, state) => _buildModalScalePage(
          state: state,
          child: const ForgotPasswordScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        pageBuilder: (context, state) => _buildModalScalePage(
          state: state,
          child: const OnboardingScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.paywall,
        pageBuilder: (context, state) => _buildModalScalePage(
          state: state,
          child: const PaywallScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.tasksStory,
        pageBuilder: (context, state) => _buildModalScalePage(
          state: state,
          child: const TasksStoryScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.focusIntention,
        pageBuilder: (context, state) {
          final focusStore = getIt<FocusStore>();
          return _buildModalScalePage(
            state: state,
            child: FocusIntentionScreen(
              onConfirm: (intention) {
                focusStore.toggleTimer(intention: intention);
              },
              onCancel: () {},
            ),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.focusReflection,
        pageBuilder: (context, state) {
          final focusStore = getIt<FocusStore>();
          final intention = state.uri.queryParameters['intention'] ?? '';
          return _buildModalScalePage(
            state: state,
            child: FocusReflectionScreen(
              intention: intention,
              onConfirm: (reflection) {
                focusStore.setFocusReflection(reflection);
              },
            ),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.dayRangeSetup,
        pageBuilder: (context, state) {
          final isInitialSetup = state.uri.queryParameters['initial'] == 'true';
          return _buildModalScalePage(
            state: state,
            child: DayRangeSetupScreen(isInitialSetup: isInitialSetup),
          );
        },
      ),
    ],
  );

  Page _buildScaleFadePage({
    required GoRouterState state,
    required Widget child,
  }) {
    return CustomTransitionPage(
      key: state.pageKey,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: animation,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.95, end: 1.0).animate(
              CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
            ),
            child: child,
          ),
        );
      },
      transitionDuration: const Duration(milliseconds: 300),
      reverseTransitionDuration: const Duration(milliseconds: 300),
    );
  }

  Page _buildModalScalePage({
    required GoRouterState state,
    required Widget child,
  }) {
    return CustomTransitionPage(
      key: state.pageKey,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: animation,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.0, end: 1.0).animate(
              CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
            ),
            alignment: Alignment.center,
            child: child,
          ),
        );
      },
      transitionDuration: const Duration(milliseconds: 400),
      reverseTransitionDuration: const Duration(milliseconds: 300),
    );
  }
}

class CustomTransitionPage<T> extends Page<T> {
  final Widget child;
  final Widget Function(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  )
  transitionsBuilder;
  final Duration transitionDuration;
  final Duration? reverseTransitionDuration;

  const CustomTransitionPage({
    required super.key,
    required this.child,
    required this.transitionsBuilder,
    this.transitionDuration = const Duration(milliseconds: 300),
    this.reverseTransitionDuration,
  });

  @override
  Route<T> createRoute(BuildContext context) {
    return PageRouteBuilder<T>(
      settings: this,
      transitionDuration: transitionDuration,
      reverseTransitionDuration:
          reverseTransitionDuration ?? transitionDuration,
      pageBuilder: (context, animation, secondaryAnimation) => child,
      transitionsBuilder: transitionsBuilder,
    );
  }
}

class MainShell extends StatelessWidget {
  final Widget child;
  final String currentLocation;
  final NavigationService navigationService = getIt<NavigationService>();
  final AuthStore authStore = getIt<AuthStore>();

  MainShell({super.key, required this.child, required this.currentLocation});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.background,
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.1),
              offset: const Offset(0, -2),
              blurRadius: 8,
            ),
          ],
        ),
        child: SafeArea(
          child: Container(
            padding: EdgeInsets.only(top: Responsive.spacing(context, 8)),
            height: Responsive.spacing(context, 70),
            child: Observer(
              builder: (_) => Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _NavItem(
                    icon: CustomIcons.home,
                    label: context.l10n.home,
                    route: AppRoutes.home,
                    isActive: currentLocation == AppRoutes.home,
                    onTap: () => navigationService.go(AppRoutes.home),
                  ),
                  _NavItem(
                    icon: CustomIcons.calendar,
                    label: context.l10n.planner,
                    route: AppRoutes.planner,
                    isActive: currentLocation == AppRoutes.planner,
                    onTap: () => navigationService.go(AppRoutes.planner),
                  ),
                  _NavItem(
                    icon: CustomIcons.message,
                    label: context.l10n.coach,
                    route: AppRoutes.coach,
                    isActive: currentLocation == AppRoutes.coach,
                    onTap: () => navigationService.go(AppRoutes.coach),
                  ),
                  _ProfileNavItem(
                    isActive: currentLocation == AppRoutes.profile,
                    isAuthenticated: authStore.isAuthenticated,
                    userName: authStore.isAuthenticated
                        ? authStore.auth!.user.name
                        : null,
                    onTap: () => navigationService.go(AppRoutes.profile),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String route;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.route,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        debugPrint('NavItem tapped: $label, route: $route');
        onTap();
      },
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isActive ? AppColors.primary : AppColors.textSecondary,
            size: Responsive.iconSize(context, 24),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: Responsive.fontSize(context, 11),
              fontWeight: FontWeight.w600,
              color: isActive ? AppColors.primary : AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileNavItem extends StatelessWidget {
  final bool isActive;
  final bool isAuthenticated;
  final String? userName;
  final VoidCallback onTap;

  const _ProfileNavItem({
    required this.isActive,
    required this.isAuthenticated,
    this.userName,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        debugPrint('ProfileNavItem tapped');
        onTap();
      },
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          isAuthenticated
              ? Container(
                  width: Responsive.iconSize(context, 32),
                  height: Responsive.iconSize(context, 32),
                  decoration: BoxDecoration(
                    color: isActive
                        ? AppColors.primary
                        : AppColors.textSecondary,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      (userName != null && userName!.isNotEmpty)
                          ? userName!.substring(0, 1).toUpperCase()
                          : 'U',
                      style: TextStyle(
                        fontSize: Responsive.fontSize(context, 14),
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                )
              : Icon(
                  CustomIcons.person,
                  color: isActive ? AppColors.primary : AppColors.textSecondary,
                  size: Responsive.iconSize(context, 24),
                ),
          const SizedBox(height: 4),
          Builder(
            builder: (context) {
              return Text(
                isAuthenticated ? context.l10n.profile : context.l10n.login,
                style: TextStyle(
                  fontSize: Responsive.fontSize(context, 11),
                  fontWeight: FontWeight.w600,
                  color: isActive ? AppColors.primary : AppColors.textSecondary,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
