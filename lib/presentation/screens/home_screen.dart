import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:intl/intl.dart';
import '../../domain/stores/task_store.dart';
import '../../domain/stores/auth_store.dart';
import '../../domain/entities/task_status.dart';
import '../../core/injection/injection.dart';
import '../../core/services/navigation_service.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/localization_extension.dart';
import '../../core/constants/app_routes.dart';
import '../theme/app_colors.dart';
import '../widgets/common/app_header.dart';
import '../widgets/common/section_title.dart';
import '../widgets/home/progress_card.dart';
import '../widgets/home/task_item.dart';
import '../widgets/home/quick_action_card.dart';
import '../widgets/auth/login_modal.dart';
import '../widgets/task/task_estimate_modal.dart';
import '../widgets/custom_icons.dart';

class HomeScreen extends StatelessWidget {
  final TaskStore taskStore;
  final _navigationService = getIt<NavigationService>();
  final _authStore = getIt<AuthStore>();

  HomeScreen({super.key, required this.taskStore});

  @override
  Widget build(BuildContext context) {
    final dateStr = DateFormat('EEEE, MMM d').format(DateTime.now());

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
                AppHeader(
                  date: dateStr,
                  title: context.l10n.appTitle,
                  actionIcon: CustomIcons.sparkles,
                  onActionTap: () => _navigationService.go(AppRoutes.coach),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.only(
                      bottom: Responsive.spacing(context, 100),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: Responsive.horizontalPadding(context),
                          child: ProgressCard(taskStore: taskStore),
                        ),
                        SizedBox(height: Responsive.spacing(context, 24)),
                        _QuickActionsSection(
                          navigationService: _navigationService,
                        ),
                        SizedBox(height: Responsive.spacing(context, 24)),
                        _TasksSection(taskStore: taskStore),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: Observer(
        builder: (_) {
          final isAuthenticated = _authStore.isAuthenticated;
          return FloatingActionButton(
            onPressed: () {
              if (isAuthenticated) {
                _navigationService.go(AppRoutes.addTask);
              } else {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (context) => const LoginModal(),
                );
              }
            },
            backgroundColor: AppColors.primary,
            elevation: 8,
            child: Icon(
              CustomIcons.plus,
              color: Colors.white,
              size: Responsive.iconSize(context, 32),
            ),
          );
        },
      ),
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

class _TasksSection extends HookWidget {
  final TaskStore taskStore;

  const _TasksSection({required this.taskStore});

  @override
  Widget build(BuildContext context) {
    final tabController = useTabController(initialLength: 2);

    return Padding(
      padding: Responsive.horizontalPadding(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionTitle(title: context.l10n.yourTasks),
          SizedBox(height: Responsive.spacing(context, 16)),
          TabBar(
            controller: tabController,
            labelColor:  AppColors.primary.withValues(alpha: 0.8),
            dividerColor: Colors.transparent,
            unselectedLabelColor: AppColors.textSecondary,
            indicatorColor: AppColors.primary.withValues(alpha: 0.8),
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
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.4,
            child: TabBarView(
              controller: tabController,
              children: [
                _ActiveTasksTab(taskStore: taskStore),
                _CompletedTasksTab(taskStore: taskStore),
              ],
            ),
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
        final activeTasks = taskStore.tasks.where((task) =>
          (task.status == TaskStatus.todo ||
           task.status == TaskStatus.planned ||
           task.status == TaskStatus.inProgress) &&
          !task.isUnplanned
        ).toList();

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

        return ListView(
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          children: activeTasks
              .asMap()
              .entries
              .map(
                (entry) => TaskItem(
                  task: entry.value,
                  onTap: () => taskStore.toggleTask(entry.value.id),
                  onStart: () async {
                    final success = await taskStore.startTask(entry.value.id);
                    if (!success && context.mounted) {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (modalContext) => TaskEstimateModal(
                          onEstimateSelected: (estimate) async {
                            await taskStore.updateTaskEstimate(entry.value.id, estimate);
                            await taskStore.startTask(entry.value.id);
                          },
                        ),
                      );
                    }
                  },
                  onComplete: () => taskStore.completeTask(entry.value.id),
                  index: entry.key,
                ),
              )
              .toList(),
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
        final completedTasks = taskStore.tasks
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

        return ListView(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          children: completedTasks
              .asMap()
              .entries
              .map(
                (entry) => TaskItem(
                  task: entry.value,
                  onTap: () => taskStore.toggleTask(entry.value.id),
                  onStart: null,
                  index: entry.key,
                ),
              )
              .toList(),
        );
      },
    );
  }
}
