part of '../../screens/home_page.dart';

class _QuickActionsSection extends StatelessWidget {
  const _QuickActionsSection();

  @override
  Widget build(BuildContext context) {
    final appNavigator = getIt<AppNavigator>();
    final analyticsService = getIt<AnalyticsService>();
    return Padding(
      padding: Responsive.horizontalPadding(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionTitle(title: context.l10n.quickActions),
          SizedBox(height: Responsive.spacing(context, 16)),
          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth > 400;
              return isWide
                  ? Row(
                      children: [
                        Expanded(
                          child: QuickActionCard(
                            icon: CustomIcons.trendingUp,
                            title: context.l10n.smartPlan,
                            onTap: () {
                              analyticsService.logEvent(
                                name: AnalyticsEvents.dashboardSmartPlanClicked,
                              );
                              appNavigator.navigate(PlannerRoute());
                            },
                          ),
                        ),
                        SizedBox(width: Responsive.spacing(context, 12)),
                        Expanded(
                          child: QuickActionCard(
                            icon: CustomIcons.timer,
                            title: context.l10n.focusMode,
                            onTap: () {
                              analyticsService.logEvent(
                                name: AnalyticsEvents.dashboardFocusModeClicked,
                              );
                              appNavigator.navigate(const FocusRoute());
                            },
                          ),
                        ),
                      ],
                    )
                  : Row(
                      children: [
                        QuickActionCard(
                          icon: CustomIcons.trendingUp,
                          title: context.l10n.smartPlan,
                          onTap: () {
                            analyticsService.logEvent(
                              name: AnalyticsEvents.dashboardSmartPlanClicked,
                            );
                            appNavigator.navigate(PlannerRoute());
                          },
                        ),
                        SizedBox(width: Responsive.spacing(context, 12)),
                        QuickActionCard(
                          icon: CustomIcons.timer,
                          title: context.l10n.focusMode,
                          onTap: () {
                            analyticsService.logEvent(
                              name: AnalyticsEvents.dashboardFocusModeClicked,
                            );
                            appNavigator.navigate(const FocusRoute());
                          },
                        ),
                      ],
                    );
            },
          ),
        ],
      ),
    );
  }
}

class _ActiveTasksTab extends StatelessWidget {
  _ActiveTasksTab();
  final AuthStore authStore = getIt<AuthStore>();
  final AnalyticsService analyticsService = getIt<AnalyticsService>();
  @override
  Widget build(BuildContext context) {
    final taskStore = getIt<TaskStore>();
    return Observer(
      builder: (_) {
        final activeTasks = taskStore.todayActivePlannedTasks;
        final isAuthenticated = authStore.isAuthenticated;

        if (activeTasks.isEmpty) {
          return _EmptyTasksPlaceholder(
            message: isAuthenticated
                ? context.l10n.noPlannedTasksYet
                : context.l10n.signInToSeeYourTasks,
          );
        }

        return ListView.builder(
          padding: EdgeInsets.zero,
          itemCount: activeTasks.length,
          itemBuilder: (context, index) {
            final task = activeTasks[index];
            return Padding(
              padding: Responsive.horizontalPadding(context),
              child: TaskItem(
                task: task,
                onTap: () {},
                onStart: () async {
                  analyticsService.logEvent(
                    name: AnalyticsEvents.dashboardTaskStartClicked,
                    parameters: {AnalyticsParams.taskId: task.id},
                  );
                  final success = await taskStore.startTask(task.id);
                  if (!success && context.mounted) {
                    showTrackedModalBottomSheet(
                      context: context,
                      modalName: 'task_estimate_modal_sheet',
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (modalContext) => TaskEstimateModal(
                        onEstimateSelected: (estimate) async {
                          await taskStore.updateTaskEstimate(task.id, estimate);
                          await taskStore.startTask(task.id);
                        },
                      ),
                    );
                  }
                },
                onComplete: () {
                  analyticsService.logEvent(
                    name: AnalyticsEvents.dashboardTaskCompleteClicked,
                    parameters: {AnalyticsParams.taskId: task.id},
                  );
                  taskStore.completeTask(task.id);
                },
                index: index,
              ),
            );
          },
        );
      },
    );
  }
}

class _CompletedTasksTab extends StatelessWidget {
  _CompletedTasksTab();
  final AuthStore authStore = getIt<AuthStore>();
  @override
  Widget build(BuildContext context) {
    final taskStore = getIt<TaskStore>();
    return Observer(
      builder: (_) {
        final completedTasks = taskStore.todayTasksForProgress
            .where((task) => task.status == TaskStatus.completed)
            .toList();
        final isAuthenticated = authStore.isAuthenticated;

        if (completedTasks.isEmpty) {
          return _EmptyTasksPlaceholder(
            message: isAuthenticated
                ? context.l10n.noCompletedTasksYet
                : context.l10n.signInToSeeYourTasks,
          );
        }

        return ListView.builder(
          padding: EdgeInsets.zero,
          itemCount: completedTasks.length,
          itemBuilder: (context, index) {
            final task = completedTasks[index];
            return Padding(
              padding: Responsive.horizontalPadding(context),
              child: TaskItem(
                task: task,
                onTap: () {},
                onStart: null,
                index: index,
              ),
            );
          },
        );
      },
    );
  }
}
