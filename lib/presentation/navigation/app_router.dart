import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../screens/home_screen.dart';
import '../screens/add_task_screen.dart';
import '../screens/coach_screen.dart';
import '../screens/focus_screen.dart';
import '../screens/planner_screen.dart';
import '../../core/injection/injection.dart';
import '../../core/services/navigation_service.dart';
import '../../core/constants/app_routes.dart';
import '../../domain/stores/task_store.dart';
import '../../domain/stores/coach_store.dart';
import '../../domain/stores/focus_store.dart';
import '../../domain/stores/planner_store.dart';
import '../widgets/custom_icons.dart';
import '../theme/app_colors.dart';
import '../../core/utils/responsive.dart';

class AppRouter {
  final NavigationService _navigationService = getIt<NavigationService>();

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
    ],
  );

  // Helper method for scale + fade transition (for bottom nav screens)
  Page _buildScaleFadePage({
    required GoRouterState state,
    required Widget child,
  }) {
    return CustomTransitionPage(
      key: state.pageKey,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        // Forward: scale from 0.95 to 1.0, fade in
        // Reverse: scale from 1.0 to 0.95, fade out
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

  // Helper method for modal scale transition (for full-screen modals)
  Page _buildModalScalePage({
    required GoRouterState state,
    required Widget child,
  }) {
    return CustomTransitionPage(
      key: state.pageKey,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        // Forward: scale from 0.0 to 1.0, fade in (appear from center)
        // Reverse: scale from 1.0 to 0.0, fade out (disappear to center)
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
              color: AppColors.primary.withOpacity(0.1),
              offset: const Offset(0, -2),
              blurRadius: 8,
            ),
          ],
        ),
        child: SafeArea(
          child: Container(
            padding: EdgeInsets.only(top: Responsive.spacing(context, 8)),
            height: Responsive.spacing(context, 70),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _NavItem(
                  icon: CustomIcons.home,
                  label: 'Home',
                  route: AppRoutes.home,
                  isActive: currentLocation == AppRoutes.home,
                  onTap: () => navigationService.go(AppRoutes.home),
                ),
                _NavItem(
                  icon: CustomIcons.calendar,
                  label: 'Planner',
                  route: AppRoutes.planner,
                  isActive: currentLocation == AppRoutes.planner,
                  onTap: () => navigationService.go(AppRoutes.planner),
                ),
                _NavItem(
                  icon: CustomIcons.message,
                  label: 'Coach',
                  route: AppRoutes.coach,
                  isActive: currentLocation == AppRoutes.coach,
                  onTap: () => navigationService.go(AppRoutes.coach),
                ),
              ],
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
