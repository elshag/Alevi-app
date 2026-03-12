import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:intl/intl.dart';
import '../../domain/stores/task_store.dart';
import '../../domain/entities/task_status.dart';
import '../../core/injection/injection.dart';
import '../../core/services/navigation_service.dart';
import '../../core/services/app_date_service.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/localization_extension.dart';
import '../../core/constants/app_routes.dart';
import '../theme/app_colors.dart';
import '../widgets/common/app_header.dart';
import '../widgets/common/section_title.dart';
import '../widgets/home/progress_card.dart';
import '../widgets/home/task_item.dart';
import '../widgets/home/quick_action_card.dart';
import '../widgets/task/task_estimate_modal.dart';
import '../widgets/task/unfinished_tasks_modal.dart';
import '../widgets/custom_icons.dart';
import '../widgets/common/create_task_fab.dart';

class HomeScreen extends HookWidget {
  final TaskStore taskStore;
  final _navigationService = getIt<NavigationService>();
  final _appDateService = getIt<AppDateService>();

  HomeScreen({super.key, required this.taskStore});

  @override
  Widget build(BuildContext context) {
    final dateStr = DateFormat('EEEE, MMM d').format(DateTime.now());
    final hasShownModal = useRef<bool>(false);
    final tabController = useTabController(initialLength: 2);

    useEffect(() {
      Future.microtask(() async {
        if (hasShownModal.value) return;

        final now = DateTime.now();
        final lastOpenDate = await _appDateService.getLastAppOpenDate();
        final isNewDay = _appDateService.isNewDay(now, lastOpenDate);

        await _appDateService.updateLastAppOpenDate(now);

        if (isNewDay) {
          Future.delayed(const Duration(milliseconds: 500), () {
            if (!context.mounted || hasShownModal.value) return;

            final unfinishedTasks = taskStore.unfinishedPreviousDayTasks;
            if (unfinishedTasks.isNotEmpty && context.mounted) {
              hasShownModal.value = true;
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (modalContext) => UnfinishedTasksModal(
                  tasks: unfinishedTasks,
                  taskStore: taskStore,
                  onDismiss: () {
                    Navigator.of(modalContext).pop();
                  },
                ),
              );
            }
          });
        }
      });
      return null;
    }, []);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: Responsive.maxContentWidth(context),
            ),
            child: NestedScrollView(
              headerSliverBuilder: (context, innerBoxIsScrolled) => [
                SliverToBoxAdapter(
                  child: AppHeader(
                    date: dateStr,
                    title: context.l10n.appTitle,
                    actionIcon: CustomIcons.sparkles,
                    onActionTap: () => _navigationService.go(AppRoutes.coach),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: Responsive.horizontalPadding(context),
                    child: ProgressCard(taskStore: taskStore),
                  ),
                ),
                SliverToBoxAdapter(
                  child: SizedBox(height: Responsive.spacing(context, 24)),
                ),
                SliverToBoxAdapter(
                  child: _QuickActionsSection(
                    navigationService: _navigationService,
                  ),
                ),
                SliverToBoxAdapter(
                  child: SizedBox(height: Responsive.spacing(context, 24)),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: Responsive.horizontalPadding(context),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SectionTitle(title: context.l10n.today),
                        SizedBox(height: Responsive.spacing(context, 16)),
                        TabBar(
                          controller: tabController,
                          labelColor: AppColors.primary.withValues(alpha: 0.8),
                          dividerColor: Colors.transparent,
                          unselectedLabelColor: AppColors.textSecondary,
                          indicatorColor: AppColors.primary.withValues(
                            alpha: 0.8,
                          ),
                          indicatorSize: TabBarIndicatorSize.tab,
                          labelStyle: TextStyle(
                            fontSize: Responsive.fontSize(context, 15),
                            fontWeight: FontWeight.w600,
                          ),
                          unselectedLabelStyle: TextStyle(
                            fontSize: Responsive.fontSize(context, 15),
                            fontWeight: FontWeight.normal,
                          ),
                          tabs: [
                            Tab(text: context.l10n.yourTasks),
                            Tab(text: context.l10n.tasksDone),
                          ],
                        ),
                        SizedBox(height: Responsive.spacing(context, 16)),
                      ],
                    ),
                  ),
                ),
              ],
              body: Padding(
                padding: EdgeInsets.only(
                  left: Responsive.horizontalPadding(context).left,
                  right: Responsive.horizontalPadding(context).right,
                ),
                child: TabBarView(
                  controller: tabController,
                  children: [
                    _ActiveTasksTab(taskStore: taskStore),
                    _CompletedTasksTab(taskStore: taskStore),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: const CreateTaskFAB(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}

class _QuickActionsSection extends StatelessWidget {
  final NavigationService navigationService;

  const _QuickActionsSection({required this.navigationService});

  @override
  Widget build(BuildContext context) {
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
                            onTap: () =>
                                navigationService.go(AppRoutes.planner),
                          ),
                        ),
                        SizedBox(width: Responsive.spacing(context, 12)),
                        Expanded(
                          child: QuickActionCard(
                            icon: CustomIcons.timer,
                            title: context.l10n.focusMode,
                            onTap: () => navigationService.go(AppRoutes.focus),
                          ),
                        ),
                      ],
                    )
                  : Row(
                      children: [
                        QuickActionCard(
                          icon: CustomIcons.trendingUp,
                          title: context.l10n.smartPlan,
                          onTap: () => navigationService.go(AppRoutes.planner),
                        ),
                        SizedBox(height: Responsive.spacing(context, 12)),
                        QuickActionCard(
                          icon: CustomIcons.timer,
                          title: context.l10n.focusMode,
                          onTap: () => navigationService.go(AppRoutes.focus),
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
  final TaskStore taskStore;

  const _ActiveTasksTab({required this.taskStore});

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) {
        final activeTasks = taskStore.todayTasks
            .where(
              (task) =>
                  (task.status == TaskStatus.todo ||
                      task.status == TaskStatus.planned ||
                      task.status == TaskStatus.inProgress) &&
                  !task.isUnplanned,
            )
            .toList();

        if (activeTasks.isEmpty) {
          return Padding(
            padding: EdgeInsets.symmetric(
              vertical: Responsive.spacing(context, 24),
            ),
            child: Center(
              child: Text(
                context.l10n.noPlannedTasksYet,
                style: TextStyle(
                  fontSize: Responsive.fontSize(context, 14),
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          );
        }

        return ListView.builder(
          padding: EdgeInsets.zero,
          itemCount: activeTasks.length,
          itemBuilder: (context, index) {
            final task = activeTasks[index];
            return TaskItem(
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
            );
          },
        );
      },
    );
  }
}

class _CompletedTasksTab extends StatelessWidget {
  final TaskStore taskStore;

  const _CompletedTasksTab({required this.taskStore});

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) {
        final completedTasks = taskStore.todayTasksForProgress
            .where((task) => task.status == TaskStatus.completed)
            .toList();

        if (completedTasks.isEmpty) {
          return Padding(
            padding: EdgeInsets.symmetric(
              vertical: Responsive.spacing(context, 24),
            ),
            child: Center(
              child: Text(
                context.l10n.noCompletedTasksYet,
                style: TextStyle(
                  fontSize: Responsive.fontSize(context, 14),
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          );
        }

        return ListView.builder(
          padding: EdgeInsets.zero,
          itemCount: completedTasks.length,
          itemBuilder: (context, index) {
            final task = completedTasks[index];
            return TaskItem(
              task: task,
              onTap: () {},
              onStart: null,
              index: index,
            );
          },
        );
      },
    );
  }
}
