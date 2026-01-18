import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../domain/stores/auth_store.dart';
import '../../domain/stores/task_store.dart';
import '../../domain/stores/language_store.dart';
import '../../core/injection/injection.dart';
import '../../core/services/navigation_service.dart';
import '../../core/services/active_hours_service.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/localization_extension.dart';
import '../../core/constants/app_routes.dart';
import '../theme/app_colors.dart';
import '../widgets/custom_icons.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authStore = getIt<AuthStore>();
    final navigationService = getIt<NavigationService>();
    final taskStore = getIt<TaskStore>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: Responsive.maxContentWidth(context),
            ),
            child: Observer(
              builder: (_) {
                if (!authStore.isAuthenticated) {
                  return _UnauthenticatedView(
                    navigationService: navigationService,
                  );
                }

                final user = authStore.auth?.user;
                final completedCount = taskStore.completedCount;
                final totalTasks = taskStore.tasks.length;

                return SingleChildScrollView(
                  padding: Responsive.horizontalPadding(context),
                  child: Column(
                    children: [
                      SizedBox(height: Responsive.spacing(context, 24)),
                      _ProfileHeader(user: user),
                      SizedBox(height: Responsive.spacing(context, 32)),
                      _StatsCard(
                        completedCount: completedCount,
                        totalTasks: totalTasks,
                      ),
                      SizedBox(height: Responsive.spacing(context, 24)),
                      _DayRangeSection(
                        authStore: authStore,
                        navigationService: navigationService,
                      ),
                      SizedBox(height: Responsive.spacing(context, 24)),
                      _MenuSection(
                        navigationService: navigationService,
                        authStore: authStore,
                        taskStore: taskStore,
                      ),
                      SizedBox(height: Responsive.spacing(context, 40)),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _UnauthenticatedView extends StatelessWidget {
  final NavigationService navigationService;

  const _UnauthenticatedView({required this.navigationService});

  @override
  Widget build(BuildContext context) {
    final authStore = getIt<AuthStore>();
    final activeHoursService = getIt<ActiveHoursService>();

    Future<void> handleGoogleSignIn() async {
      final success = await authStore.signInWithGoogle();

      if (success && context.mounted) {
        if (authStore.auth != null) {
          await activeHoursService.resetActiveHoursCardDismissalForUser(
            authStore.auth!.user.id,
          );
        }
      }
    }

    return SingleChildScrollView(
      padding: Responsive.horizontalPadding(context),
      child: Column(
        children: [
          SizedBox(height: Responsive.spacing(context, 80)),
          Icon(
            CustomIcons.person,
            size: Responsive.iconSize(context, 100),
            color: AppColors.textSecondary,
          ),
          SizedBox(height: Responsive.spacing(context, 24)),
          Text(
            context.l10n.welcome,
            style: TextStyle(
              fontSize: Responsive.fontSize(context, 24),
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: Responsive.spacing(context, 8)),
          Text(
            context.l10n.loginToAccessProfile,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: Responsive.fontSize(context, 16),
              color: AppColors.textSecondary,
            ),
          ),
          SizedBox(height: Responsive.spacing(context, 48)),
          Observer(
            builder: (_) => _buildGoogleSignInButton(context, authStore, handleGoogleSignIn),
          ),
          SizedBox(height: Responsive.spacing(context, 16)),
          Observer(
            builder: (_) {
              if (authStore.errorMessage != null) {
                return Container(
                  padding: EdgeInsets.all(
                    Responsive.spacing(context, 12),
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.priorityHigh.withValues(
                      alpha: 0.1,
                    ),
                    borderRadius: BorderRadius.circular(
                      Responsive.borderRadius(context, 12),
                    ),
                  ),
                  child: Text(
                    authStore.errorMessage!,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: Responsive.fontSize(context, 14),
                      color: AppColors.priorityHigh,
                    ),
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
          SizedBox(height: Responsive.spacing(context, 40)),
        ],
      ),
    );
  }

  Widget _buildGoogleSignInButton(
    BuildContext context,
    AuthStore authStore,
    VoidCallback onPressed,
  ) {
    return GestureDetector(
      onTap: authStore.isLoading ? null : onPressed,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(
          vertical: Responsive.spacing(context, 18),
          horizontal: Responsive.spacing(context, 24),
        ),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(
            Responsive.borderRadius(context, 16),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (authStore.isLoading)
              SizedBox(
                width: Responsive.spacing(context, 20),
                height: Responsive.spacing(context, 20),
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            else ...[
              Container(
                width: Responsive.spacing(context, 24),
                height: Responsive.spacing(context, 24),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: Colors.white,
                ),
                child: Image.network(
                  'https://www.google.com/favicon.ico',
                  width: Responsive.spacing(context, 24),
                  height: Responsive.spacing(context, 24),
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(
                      Icons.g_mobiledata,
                      size: Responsive.spacing(context, 24),
                      color: AppColors.primary,
                    );
                  },
                ),
              ),
              SizedBox(width: Responsive.spacing(context, 12)),
              Text(
                'Continue with Google',
                style: TextStyle(
                  fontSize: Responsive.fontSize(context, 16),
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  final dynamic user;

  const _ProfileHeader({required this.user});

  @override
  Widget build(BuildContext context) {
    final initials = user?.name != null && user!.name.isNotEmpty
        ? user!.name
            .split(' ')
            .map((n) => n[0])
            .take(2)
            .join()
            .toUpperCase()
        : 'U';

    return Column(
      children: [
        Container(
          width: Responsive.iconSize(context, 120),
          height: Responsive.iconSize(context, 120),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.primary,
                AppColors.primary.withValues(alpha: 0.7),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.3),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Center(
            child: Text(
              initials,
              style: TextStyle(
                fontSize: Responsive.fontSize(context, 36),
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
        ),
        SizedBox(height: Responsive.spacing(context, 20)),
        Text(
          user?.name ?? context.l10n.user,
          style: TextStyle(
            fontSize: Responsive.fontSize(context, 28),
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: Responsive.spacing(context, 8)),
        Text(
          user?.email ?? '',
          style: TextStyle(
            fontSize: Responsive.fontSize(context, 16),
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

class _StatsCard extends StatelessWidget {
  final int completedCount;
  final int totalTasks;

  const _StatsCard({
    required this.completedCount,
    required this.totalTasks,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Responsive.spacing(context, 24)),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primary.withValues(alpha: 0.1),
            AppColors.lightBlue,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(
          Responsive.borderRadius(context, 20),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _StatItem(
            icon: CustomIcons.checkCircle,
            value: completedCount.toString(),
            label: context.l10n.completed,
          ),
          Container(
            width: 1,
            height: Responsive.spacing(context, 40),
            color: AppColors.border,
          ),
          _StatItem(
            icon: CustomIcons.circle,
            value: totalTasks.toString(),
            label: context.l10n.totalTasks,
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _StatItem({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(
          icon,
          size: Responsive.iconSize(context, 32),
          color: AppColors.primary,
        ),
        SizedBox(height: Responsive.spacing(context, 8)),
        Text(
          value,
          style: TextStyle(
            fontSize: Responsive.fontSize(context, 24),
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: Responsive.spacing(context, 4)),
        Text(
          label,
          style: TextStyle(
            fontSize: Responsive.fontSize(context, 14),
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

class _MenuSection extends StatelessWidget {
  final NavigationService navigationService;
  final AuthStore authStore;
  final TaskStore taskStore;

  const _MenuSection({
    required this.navigationService,
    required this.authStore,
    required this.taskStore,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _MenuCard(
          icon: CustomIcons.history,
          title: context.l10n.tasksStory,
          subtitle: context.l10n.viewCompletedTasks,
          onTap: () {
            navigationService.push(AppRoutes.tasksStory);
          },
          iconColor: AppColors.primary,
        ),
        SizedBox(height: Responsive.spacing(context, 12)),
        _LanguageCard(),
        SizedBox(height: Responsive.spacing(context, 12)),
        _NotificationCard(authStore: authStore),
        SizedBox(height: Responsive.spacing(context, 12)),
        _MenuCard(
          icon: CustomIcons.logout,
          title: context.l10n.logout,
          subtitle: context.l10n.signOut,
          onTap: () async {
            final shouldLogout = await showDialog<bool>(
              context: context,
              builder: (context) => AlertDialog(
                title: Text(
                  context.l10n.logout,
                  style: TextStyle(
                    fontSize: Responsive.fontSize(context, 20),
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                content: Text(
                  context.l10n.logoutConfirm,
                  style: TextStyle(
                    fontSize: Responsive.fontSize(context, 16),
                    color: AppColors.textSecondary,
                  ),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    Responsive.borderRadius(context, 16),
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(false),
                    child: Text(
                      context.l10n.cancel,
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(true),
                    child: Text(
                      context.l10n.logout,
                      style: TextStyle(
                        color: AppColors.priorityHigh,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            );

            if (shouldLogout == true) {
              await authStore.signOut();
              if (context.mounted) {
                navigationService.go(AppRoutes.home);
              }
            }
          },
          iconColor: AppColors.priorityHigh,
        ),
      ],
    );
  }
}

class _MenuCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final Color iconColor;

  const _MenuCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(Responsive.spacing(context, 20)),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(
            Responsive.borderRadius(context, 16),
          ),
          border: Border.all(
            color: AppColors.border,
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(Responsive.spacing(context, 12)),
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(
                  Responsive.borderRadius(context, 12),
                ),
              ),
              child: Icon(
                icon,
                size: Responsive.iconSize(context, 24),
                color: iconColor,
              ),
            ),
            SizedBox(width: Responsive.spacing(context, 16)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: Responsive.fontSize(context, 18),
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: Responsive.spacing(context, 4)),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: Responsive.fontSize(context, 14),
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              CustomIcons.chevronRight,
              size: Responsive.iconSize(context, 20),
              color: AppColors.textSecondary,
            ),
          ],
        ),
      ),
    );
  }
}

class _LanguageCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final languageStore = getIt<LanguageStore>();
    
    return Observer(
      builder: (_) => GestureDetector(
        onTap: () => _showLanguageSelector(context, languageStore),
        child: Container(
          padding: EdgeInsets.all(Responsive.spacing(context, 20)),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(
              Responsive.borderRadius(context, 16),
            ),
            border: Border.all(
              color: AppColors.border,
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(Responsive.spacing(context, 12)),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(
                    Responsive.borderRadius(context, 12),
                  ),
                ),
                child: Icon(
                  Icons.language,
                  size: Responsive.iconSize(context, 24),
                  color: AppColors.primary,
                ),
              ),
              SizedBox(width: Responsive.spacing(context, 16)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.languages,
                      style: TextStyle(
                        fontSize: Responsive.fontSize(context, 18),
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(height: Responsive.spacing(context, 4)),
                    Text(
                      languageStore.getLanguageName(languageStore.currentLocale),
                      style: TextStyle(
                        fontSize: Responsive.fontSize(context, 14),
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                CustomIcons.chevronRight,
                size: Responsive.iconSize(context, 20),
                color: AppColors.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  void _showLanguageSelector(BuildContext context, LanguageStore languageStore) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => _LanguageSelectorSheet(languageStore: languageStore),
    );
  }
}

class _LanguageSelectorSheet extends StatelessWidget {
  final LanguageStore languageStore;
  
  const _LanguageSelectorSheet({required this.languageStore});
  
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(Responsive.borderRadius(context, 24)),
        ),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: EdgeInsets.only(top: Responsive.spacing(context, 12)),
              width: Responsive.spacing(context, 40),
              height: Responsive.spacing(context, 4),
              decoration: BoxDecoration(
                color: AppColors.border,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(Responsive.spacing(context, 24)),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(Responsive.spacing(context, 12)),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(
                        Responsive.borderRadius(context, 12),
                      ),
                    ),
                    child: Icon(
                      Icons.language,
                      size: Responsive.iconSize(context, 24),
                      color: AppColors.primary,
                    ),
                  ),
                  SizedBox(width: Responsive.spacing(context, 16)),
                  Expanded(
                    child: Text(
                      context.l10n.languages,
                      style: TextStyle(
                        fontSize: Responsive.fontSize(context, 24),
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: Icon(
                      Icons.close,
                      color: AppColors.textSecondary,
                      size: Responsive.iconSize(context, 24),
                    ),
                  ),
                ],
              ),
            ),
            Observer(
              builder: (_) {
                final currentLocale = languageStore.currentLocale;
                return ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.fromLTRB(
                    Responsive.spacing(context, 24),
                    0,
                    Responsive.spacing(context, 24),
                    Responsive.spacing(context, 24),
                  ),
                  itemCount: languageStore.supportedLocales.length,
                  separatorBuilder: (_, __) => SizedBox(height: Responsive.spacing(context, 8)),
                  itemBuilder: (context, index) {
                    final locale = languageStore.supportedLocales[index];
                    final isSelected = currentLocale.languageCode == locale.languageCode;
                  
                  return GestureDetector(
                    onTap: () async {
                      await languageStore.setLocale(locale);
                      if (context.mounted) {
                        Navigator.of(context).pop();
                      }
                    },
                    child: Container(
                      padding: EdgeInsets.all(Responsive.spacing(context, 20)),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.primary.withValues(alpha: 0.1)
                            : AppColors.cardBackground,
                        borderRadius: BorderRadius.circular(
                          Responsive.borderRadius(context, 16),
                        ),
                        border: Border.all(
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.border,
                          width: isSelected ? 2 : 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              languageStore.getLanguageName(locale),
                              style: TextStyle(
                                fontSize: Responsive.fontSize(context, 16),
                                fontWeight: isSelected
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                color: isSelected
                                    ? AppColors.primary
                                    : AppColors.textPrimary,
                              ),
                            ),
                          ),
                          if (isSelected)
                            Icon(
                              Icons.check_circle,
                              color: AppColors.primary,
                              size: Responsive.iconSize(context, 24),
                            ),
                        ],
                      ),
                    ),
                  );
                },
                );
              },
            ),
            SizedBox(height: Responsive.spacing(context, 24)),
          ],
        ),
      ),
    );
  }
}

class _DayRangeSection extends StatelessWidget {
  final AuthStore authStore;
  final NavigationService navigationService;

  const _DayRangeSection({
    required this.authStore,
    required this.navigationService,
  });

  String _formatTime(int? minutes) {
    if (minutes == null) return '';
    final hour = minutes ~/ 60;
    final minute = minutes % 60;
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    final minuteStr = minute.toString().padLeft(2, '0');
    return '$displayHour:$minuteStr $period';
  }

  String _formatEstimate(int? minutes) {
    if (minutes == null) return '';
    final hours = minutes ~/ 60;
    return hours == 1 ? '$hours hour' : '$hours hours';
  }

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) {
        final user = authStore.auth?.user;
        final dayStartTime = user?.dayStartTime;
        final dayEndTime = user?.dayEndTime;
        final dailyEstimate = user?.dailyEstimate;

        return Container(
          padding: EdgeInsets.all(Responsive.spacing(context, 20)),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(
              Responsive.borderRadius(context, 16),
            ),
            border: Border.all(
              color: AppColors.border,
              width: 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(Responsive.spacing(context, 12)),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(
                        Responsive.borderRadius(context, 12),
                      ),
                    ),
                    child: Icon(
                      Icons.schedule,
                      size: Responsive.iconSize(context, 24),
                      color: AppColors.primary,
                    ),
                  ),
                  SizedBox(width: Responsive.spacing(context, 16)),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.l10n.dayRange,
                          style: TextStyle(
                            fontSize: Responsive.fontSize(context, 18),
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        SizedBox(height: Responsive.spacing(context, 4)),
                        Text(
                          context.l10n.editDayRange,
                          style: TextStyle(
                            fontSize: Responsive.fontSize(context, 14),
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      navigationService.push(AppRoutes.dayRangeSetup);
                    },
                    icon: Icon(
                      Icons.edit,
                      size: Responsive.iconSize(context, 20),
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
              if (dayStartTime != null && dayEndTime != null && dailyEstimate != null) ...[
                SizedBox(height: Responsive.spacing(context, 20)),
                Divider(color: AppColors.border),
                SizedBox(height: Responsive.spacing(context, 16)),
                _DayRangeInfoItem(
                  label: context.l10n.dayStartTime,
                  value: _formatTime(dayStartTime),
                ),
                SizedBox(height: Responsive.spacing(context, 12)),
                _DayRangeInfoItem(
                  label: context.l10n.dayEndTime,
                  value: _formatTime(dayEndTime),
                ),
                SizedBox(height: Responsive.spacing(context, 12)),
                _DayRangeInfoItem(
                  label: context.l10n.dailyEstimate,
                  value: _formatEstimate(dailyEstimate),
                ),
              ] else ...[
                SizedBox(height: Responsive.spacing(context, 16)),
                Container(
                  padding: EdgeInsets.all(Responsive.spacing(context, 16)),
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(
                      Responsive.borderRadius(context, 12),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.info_outline,
                        size: Responsive.iconSize(context, 20),
                        color: AppColors.textSecondary,
                      ),
                      SizedBox(width: Responsive.spacing(context, 12)),
                      Expanded(
                        child: Text(
                          context.l10n.dayRangeNotSet,
                          style: TextStyle(
                            fontSize: Responsive.fontSize(context, 14),
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _DayRangeInfoItem extends StatelessWidget {
  final String label;
  final String value;

  const _DayRangeInfoItem({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: Responsive.fontSize(context, 14),
            color: AppColors.textSecondary,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: Responsive.fontSize(context, 14),
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}

class _NotificationCard extends StatelessWidget {
  final AuthStore authStore;

  const _NotificationCard({required this.authStore});

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) {
        final currentAuth = authStore.auth;
        final notificationsEnabled = currentAuth?.user.notificationsEnabled ?? true;
        
        return Container(
          padding: EdgeInsets.all(Responsive.spacing(context, 20)),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(
              Responsive.borderRadius(context, 16),
            ),
            border: Border.all(
              color: AppColors.border,
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(Responsive.spacing(context, 12)),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(
                    Responsive.borderRadius(context, 12),
                  ),
                ),
                child: Icon(
                  Icons.notifications_outlined,
                  size: Responsive.iconSize(context, 24),
                  color: AppColors.primary,
                ),
              ),
              SizedBox(width: Responsive.spacing(context, 16)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.notifications,
                      style: TextStyle(
                        fontSize: Responsive.fontSize(context, 18),
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(height: Responsive.spacing(context, 4)),
                    Text(
                      context.l10n.manageNotifications,
                      style: TextStyle(
                        fontSize: Responsive.fontSize(context, 14),
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Switch(
                value: notificationsEnabled,
                onChanged: (value) async {
                  await authStore.updateNotificationSettings(value);
                },
                activeColor: AppColors.primary,
              ),
            ],
          ),
        );
      },
    );
  }
}
