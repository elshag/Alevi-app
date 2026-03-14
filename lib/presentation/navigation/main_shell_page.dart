import 'package:alevi/presentation/navigation/app_router.gr.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';

import '../../core/injection/injection.dart';
import '../../core/utils/localization_extension.dart';
import '../../core/utils/responsive.dart';
import '../../domain/stores/auth_store.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_icons.dart';

@RoutePage()
class MainShellPage extends StatelessWidget {
  const MainShellPage({super.key});

  @override
  Widget build(BuildContext context) {
    final authStore = getIt<AuthStore>();

    return AutoTabsScaffold(
      routes: [
        HomeRoute(),
        PlannerRoute(),
        const CoachRoute(),
        const ProfileRoute(),
      ],
      bottomNavigationBuilder:
          (BuildContext navContext, TabsRouter tabsRouter) {
            return Container(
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
              child: Container(
                padding: EdgeInsets.only(
                  top: Responsive.spacing(navContext, 8),
                ),
                height: Responsive.spacing(navContext, 70),
                child: Observer(
                  builder: (_) => Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _NavItem(
                        icon: CustomIcons.home,
                        label: navContext.l10n.home,
                        isActive: tabsRouter.activeIndex == 0,
                        onTap: () => tabsRouter.setActiveIndex(0),
                      ),
                      _NavItem(
                        icon: CustomIcons.calendar,
                        label: navContext.l10n.planner,
                        isActive: tabsRouter.activeIndex == 1,
                        onTap: () => tabsRouter.setActiveIndex(1),
                      ),
                      _NavItem(
                        icon: CustomIcons.message,
                        label: navContext.l10n.coach,
                        isActive: tabsRouter.activeIndex == 2,
                        onTap: () => tabsRouter.setActiveIndex(2),
                      ),
                      _ProfileNavItem(
                        isActive: tabsRouter.activeIndex == 3,
                        isAuthenticated: authStore.isAuthenticated,
                        userName: authStore.isAuthenticated
                            ? authStore.auth!.user.name
                            : null,
                        onTap: () => tabsRouter.setActiveIndex(3),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        debugPrint('NavItem tapped: $label');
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
            style: context.appTheme.labelSmall.copyWith(
              color: isActive
                  ? AppColors.primary
                  : context.appTheme.textSecondary,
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
                      style: context.appTheme.subtitle2.copyWith(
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
                style: context.appTheme.labelSmall.copyWith(
                  color: isActive
                      ? AppColors.primary
                      : context.appTheme.textSecondary,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
