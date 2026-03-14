part of 'home_page.dart';

class _QuickActionsSection extends StatelessWidget {
  const _QuickActionsSection();

  @override
  Widget build(BuildContext context) {
    final appNavigator = getIt<AppNavigator>();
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
                            onTap: () => appNavigator.navigate(PlannerRoute()),
                          ),
                        ),
                        SizedBox(width: Responsive.spacing(context, 12)),
                        Expanded(
                          child: QuickActionCard(
                            icon: CustomIcons.timer,
                            title: context.l10n.focusMode,
                            onTap: () =>
                                appNavigator.navigate(const FocusRoute()),
                          ),
                        ),
                      ],
                    )
                  : Row(
                      children: [
                        QuickActionCard(
                          icon: CustomIcons.trendingUp,
                          title: context.l10n.smartPlan,
                          onTap: () => appNavigator.navigate(PlannerRoute()),
                        ),
                        SizedBox(width: Responsive.spacing(context, 12)),
                        QuickActionCard(
                          icon: CustomIcons.timer,
                          title: context.l10n.focusMode,
                          onTap: () =>
                              appNavigator.navigate(const FocusRoute()),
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
  const _ActiveTasksTab();

  @override
  Widget build(BuildContext context) {
    final taskStore = getIt<TaskStore>();
    return Observer(
      builder: (_) {
        final activeTasks = taskStore.todayActivePlannedTasks;

        if (activeTasks.isEmpty) {
          return _EmptyTasksPlaceholder(
            message: context.l10n.noPlannedTasksYet,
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
                  final success = await taskStore.startTask(task.id);
                  if (!success && context.mounted) {
                    showModalBottomSheet(
                      context: context,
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
                onComplete: () => taskStore.completeTask(task.id),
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
  const _CompletedTasksTab();

  @override
  Widget build(BuildContext context) {
    final taskStore = getIt<TaskStore>();
    return Observer(
      builder: (_) {
        final completedTasks = taskStore.todayTasksForProgress
            .where((task) => task.status == TaskStatus.completed)
            .toList();

        if (completedTasks.isEmpty) {
          return _EmptyTasksPlaceholder(
            message: context.l10n.noCompletedTasksYet,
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
