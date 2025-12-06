import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../domain/stores/task_store.dart';
import '../theme/app_colors.dart';
import '../widgets/custom_icons.dart';
import 'package:intl/intl.dart';
import '../../core/injection/injection.dart';
import '../../core/services/navigation_service.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/responsive_text_styles.dart';

class HomeScreen extends StatelessWidget {
  final TaskStore taskStore;
  final _navigationService = getIt<NavigationService>();

  HomeScreen({super.key, required this.taskStore});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final dateStr = DateFormat('EEEE, MMM d').format(now);
    final isTablet = Responsive.isTablet(context);
    final isMobile = Responsive.isMobile(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: Responsive.maxContentWidth(context),
            ),
            child: Column(
              children: [
                // Header
                Padding(
                  padding: Responsive.horizontalPadding(context).copyWith(
                    top: Responsive.spacing(context, 20),
                    bottom: Responsive.spacing(context, 20),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              dateStr,
                              style: context.responsiveTextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: AppColors.textSecondary,
                              ),
                            ),
                            SizedBox(height: Responsive.spacing(context, 4)),
                            Text(
                              'MindPilot',
                              style: context.responsiveTextStyle(
                                fontSize: isTablet ? 36 : 32,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: Responsive.spacing(context, 12)),
                      GestureDetector(
                        onTap: () => _navigationService.go('/coach'),
                        child: Container(
                          width: Responsive.iconSize(context, 48),
                          height: Responsive.iconSize(context, 48),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(
                              Responsive.iconSize(context, 24),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primary.withOpacity(0.3),
                                offset: const Offset(0, 4),
                                blurRadius: 8,
                              ),
                            ],
                          ),
                          child: Icon(
                            CustomIcons.sparkles,
                            color: Colors.white,
                            size: Responsive.iconSize(context, 24),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Content
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.only(
                      bottom: Responsive.spacing(context, 100),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Progress Card
                        Padding(
                          padding: Responsive.horizontalPadding(context),
                          child: Observer(
                            builder: (_) => Container(
                              padding: EdgeInsets.all(
                                Responsive.spacing(context, 24),
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.background,
                                borderRadius: BorderRadius.circular(
                                  Responsive.borderRadius(context, 24),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.primary.withOpacity(0.08),
                                    offset: const Offset(0, 4),
                                    blurRadius: 16,
                                  ),
                                ],
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Today's Progress",
                                          style: context.responsiveTextStyle(
                                            fontSize: isTablet ? 18 : 16,
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.textPrimary,
                                          ),
                                        ),
                                        SizedBox(
                                          height: Responsive.spacing(
                                            context,
                                            8,
                                          ),
                                        ),
                                        Text(
                                          "${taskStore.completedCount} of ${taskStore.tasks.length} tasks completed",
                                          style: context.responsiveTextStyle(
                                            fontSize: 14,
                                            color: AppColors.textSecondary,
                                          ),
                                        ),
                                        SizedBox(
                                          height: Responsive.spacing(
                                            context,
                                            16,
                                          ),
                                        ),
                                        Container(
                                          height: Responsive.spacing(
                                            context,
                                            8,
                                          ),
                                          decoration: BoxDecoration(
                                            color: AppColors.border,
                                            borderRadius: BorderRadius.circular(
                                              Responsive.borderRadius(
                                                context,
                                                4,
                                              ),
                                            ),
                                          ),
                                          child: FractionallySizedBox(
                                            alignment: Alignment.centerLeft,
                                            widthFactor:
                                                taskStore.progress / 100,
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color: AppColors.primary,
                                                borderRadius:
                                                    BorderRadius.circular(
                                                      Responsive.borderRadius(
                                                        context,
                                                        4,
                                                      ),
                                                    ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    width: Responsive.spacing(context, 16),
                                  ),
                                  Container(
                                    width: Responsive.iconSize(context, 80),
                                    height: Responsive.iconSize(context, 80),
                                    decoration: BoxDecoration(
                                      color: AppColors.lightBlue,
                                      borderRadius: BorderRadius.circular(
                                        Responsive.iconSize(context, 40),
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        "${taskStore.progress.round()}%",
                                        style: context.responsiveTextStyle(
                                          fontSize: isTablet ? 28 : 24,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.primary,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        SizedBox(height: Responsive.spacing(context, 24)),

                        // Quick Actions
                        Padding(
                          padding: Responsive.horizontalPadding(context),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Quick Actions',
                                style: context.responsiveTextStyle(
                                  fontSize: isTablet ? 20 : 18,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              SizedBox(height: Responsive.spacing(context, 16)),
                              LayoutBuilder(
                                builder: (context, constraints) {
                                  final isWide = constraints.maxWidth > 400;
                                  return isWide
                                      ? Row(
                                          children: [
                                            Expanded(
                                              child: _QuickActionCard(
                                                context: context,
                                                icon: CustomIcons.trendingUp,
                                                title: 'Smart Plan',
                                                onTap: () => _navigationService
                                                    .go('/planner'),
                                              ),
                                            ),
                                            SizedBox(
                                              width: Responsive.spacing(
                                                context,
                                                12,
                                              ),
                                            ),
                                            Expanded(
                                              child: _QuickActionCard(
                                                context: context,
                                                icon: CustomIcons.timer,
                                                title: 'Focus Mode',
                                                onTap: () => _navigationService
                                                    .go('/focus'),
                                              ),
                                            ),
                                          ],
                                        )
                                      : Column(
                                          children: [
                                            _QuickActionCard(
                                              context: context,
                                              icon: CustomIcons.trendingUp,
                                              title: 'Smart Plan',
                                              onTap: () => _navigationService
                                                  .go('/planner'),
                                            ),
                                            SizedBox(
                                              height: Responsive.spacing(
                                                context,
                                                12,
                                              ),
                                            ),
                                            _QuickActionCard(
                                              context: context,
                                              icon: CustomIcons.timer,
                                              title: 'Focus Mode',
                                              onTap: () => _navigationService
                                                  .go('/focus'),
                                            ),
                                          ],
                                        );
                                },
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: Responsive.spacing(context, 24)),

                        // Tasks List
                        Padding(
                          padding: Responsive.horizontalPadding(context),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Your Tasks',
                                style: context.responsiveTextStyle(
                                  fontSize: isTablet ? 20 : 18,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              SizedBox(height: Responsive.spacing(context, 16)),
                              Observer(
                                builder: (_) => Column(
                                  children: taskStore.tasks.map((task) {
                                    return GestureDetector(
                                      onTap: () =>
                                          taskStore.toggleTask(task.id),
                                      child: Container(
                                        margin: EdgeInsets.only(
                                          bottom: Responsive.spacing(
                                            context,
                                            12,
                                          ),
                                        ),
                                        padding: EdgeInsets.all(
                                          Responsive.spacing(context, 16),
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppColors.background,
                                          borderRadius: BorderRadius.circular(
                                            Responsive.borderRadius(
                                              context,
                                              16,
                                            ),
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: AppColors.primary
                                                  .withOpacity(0.04),
                                              offset: const Offset(0, 2),
                                              blurRadius: 8,
                                            ),
                                          ],
                                        ),
                                        child: Row(
                                          children: [
                                            Icon(
                                              task.completed
                                                  ? CustomIcons.checkCircle
                                                  : CustomIcons.circle,
                                              color: task.completed
                                                  ? AppColors.primary
                                                  : AppColors.textSecondary,
                                              size: Responsive.iconSize(
                                                context,
                                                24,
                                              ),
                                            ),
                                            SizedBox(
                                              width: Responsive.spacing(
                                                context,
                                                12,
                                              ),
                                            ),
                                            Expanded(
                                              child: Text(
                                                task.title,
                                                style: context
                                                    .responsiveTextStyle(
                                                      fontSize: 15,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      color: task.completed
                                                          ? AppColors
                                                                .textSecondary
                                                          : AppColors
                                                                .textPrimary,
                                                      height: 1.4,
                                                    )
                                                    .copyWith(
                                                      decoration: task.completed
                                                          ? TextDecoration
                                                                .lineThrough
                                                          : null,
                                                    ),
                                              ),
                                            ),
                                            if (task.priority == "high" &&
                                                !task.completed)
                                              Container(
                                                width: Responsive.spacing(
                                                  context,
                                                  8,
                                                ),
                                                height: Responsive.spacing(
                                                  context,
                                                  8,
                                                ),
                                                decoration: const BoxDecoration(
                                                  color: AppColors.priorityHigh,
                                                  shape: BoxShape.circle,
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      // Floating Action Button
      floatingActionButton: FloatingActionButton(
        onPressed: () => _navigationService.go('/add-task'),
        backgroundColor: AppColors.primary,
        elevation: 8,
        child: Icon(
          CustomIcons.plus,
          color: Colors.white,
          size: Responsive.iconSize(context, 32),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  final BuildContext context;
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _QuickActionCard({
    required this.context,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(Responsive.spacing(context, 20)),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(
            Responsive.borderRadius(context, 20),
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.06),
              offset: const Offset(0, 2),
              blurRadius: 12,
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              width: Responsive.iconSize(context, 48),
              height: Responsive.iconSize(context, 48),
              decoration: BoxDecoration(
                color: AppColors.lightBlue,
                borderRadius: BorderRadius.circular(
                  Responsive.iconSize(context, 24),
                ),
              ),
              child: Icon(
                icon,
                color: AppColors.primary,
                size: Responsive.iconSize(context, 24),
              ),
            ),
            SizedBox(height: Responsive.spacing(context, 12)),
            Text(
              title,
              style: context.responsiveTextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
