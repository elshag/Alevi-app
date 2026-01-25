import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:intl/intl.dart';
import '../../domain/stores/planner_store.dart';
import '../../domain/stores/auth_store.dart';
import '../../domain/stores/task_store.dart';
import '../../domain/entities/draft_plan.dart';
import '../../domain/entities/task_status.dart';
import '../../core/injection/injection.dart';
import '../../core/services/ai_planning_service.dart';
import '../../core/services/navigation_service.dart';
import '../../core/constants/app_routes.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/localization_extension.dart';
import '../theme/app_colors.dart';
import '../widgets/planner/planner_header.dart';
import '../widgets/planner/timeline_view.dart';
import '../widgets/planner/unscheduled_tasks_card.dart';
import '../widgets/home/date_range_selector.dart';
import '../widgets/planner/ai_plan_preview_modal.dart';
import '../widgets/planner/multi_day_plan_preview_modal.dart';
import '../widgets/planner/plan_success_celebration.dart';
import '../widgets/planner/no_tasks_modal.dart';
import '../widgets/auth/login_modal.dart';
import '../widgets/common/create_task_fab.dart';

class PlannerScreen extends HookWidget {
  final PlannerStore plannerStore;

  const PlannerScreen({super.key, required this.plannerStore});

  @override
  Widget build(BuildContext context) {
    final authStore = getIt<AuthStore>();
    final taskStore = getIt<TaskStore>();
    final aiPlanningService = getIt<AiPlanningService>();
    final navigationService = getIt<NavigationService>();
    final scrollController = useScrollController();
    final isLoadingPlan = useState(false);
    final currentDraftPlan = useState<DraftPlan?>(null);
    final currentMultiDayDraftPlan = useState<MultiDayDraftPlan?>(null);
    final isDragging = useMemoized(() => ValueNotifier<bool>(false));
    
    useEffect(() {
      return () => isDragging.dispose();
    }, []);

    useEffect(() {
      Future.delayed(const Duration(milliseconds: 300), () {
        if (scrollController.hasClients) {
          final now = DateTime.now();
          final currentHour = now.hour;
          if (currentHour >= 6 && currentHour <= 23) {
            final scrollOffset = (currentHour - 6) * 70.0 + (now.minute / 60) * 70.0;
            scrollController.animateTo(
              scrollOffset.clamp(0.0, scrollController.position.maxScrollExtent),
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeOutCubic,
            );
          }
        }
      });
      return null;
    }, []);



    void _showCelebration(BuildContext context, int tasksPlanned) {
      showDialog(
        context: context,
        barrierDismissible: false,
        barrierColor: Colors.transparent,
        builder: (dialogContext) => PlanSuccessCelebration(
          tasksPlanned: tasksPlanned,
          onDismiss: () {
            Navigator.of(dialogContext).pop();
          },
        ),
      );
    }

    void _showMultiDayPlanPreview(
      BuildContext context,
      MultiDayDraftPlan multiDayPlan,
      TaskStore taskStore,
      AuthStore authStore,
      AiPlanningService aiPlanningService,
      PlannerStore plannerStore,
    ) {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (modalContext) => MultiDayPlanPreviewModal(
          multiDayPlan: multiDayPlan,
          onApply: () async {
            Navigator.of(modalContext).pop();
            final allTaskBlocks = <String, PlannedBlock>{};
            for (final entry in multiDayPlan.plansByDate.entries) {
              final date = entry.key;
              final plan = entry.value;
              final taskBlocks = <String, PlannedBlock>{};
              for (final block in plan.tasksByBlock.keys) {
                for (final item in plan.tasksByBlock[block]!) {
                  taskBlocks[item.task.id] = item.plannedBlock;
                  allTaskBlocks[item.task.id] = item.plannedBlock;
                }
              }
              plannerStore.setPlannedTasksForDate(date, taskBlocks);
            }
            await taskStore.applyAiPlan(allTaskBlocks);
            currentMultiDayDraftPlan.value = null;
            
            if (context.mounted) {
              _showCelebration(context, multiDayPlan.totalPlannedTasks);
            }
          },
          onEdit: () {
            Navigator.of(modalContext).pop();
            currentMultiDayDraftPlan.value = null;
          },
          onTryAnother: () async {
            Navigator.of(modalContext).pop();
            final dayStartTime = authStore.auth?.user.dayStartTime;
            final dayEndTime = authStore.auth?.user.dayEndTime;
            
            try {
              isLoadingPlan.value = true;
              final rangeDays = plannerStore.selectedRangeDays;
              final newMultiDayPlan = await aiPlanningService.createDraftPlanForRange(
                allTasks: taskStore.tasks,
                dayStartTime: dayStartTime,
                dayEndTime: dayEndTime,
                dateRange: rangeDays,
              );
              
              if (context.mounted) {
                _showMultiDayPlanPreview(context, newMultiDayPlan, taskStore, authStore, aiPlanningService, plannerStore);
              }
            } catch (e) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(context.l10n.failedToCreateNewPlan(e.toString())),
                    backgroundColor: AppColors.priorityHigh,
                  ),
                );
              }
            } finally {
              isLoadingPlan.value = false;
            }
          },
        ),
      );
    }

    void _showPlanPreview(
      BuildContext context,
      DraftPlan draftPlan,
      TaskStore taskStore,
      AuthStore authStore,
      AiPlanningService aiPlanningService,
    ) {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (modalContext) => AiPlanPreviewModal(
          draftPlan: draftPlan,
          onApply: () async {
            Navigator.of(modalContext).pop();
            final taskBlocks = <String, PlannedBlock>{};
            for (final block in draftPlan.tasksByBlock.keys) {
              for (final item in draftPlan.tasksByBlock[block]!) {
                taskBlocks[item.task.id] = item.plannedBlock;
              }
            }
            await taskStore.applyAiPlan(taskBlocks);
            currentDraftPlan.value = null;
            
            if (context.mounted) {
              _showCelebration(context, draftPlan.totalPlannedTasks);
            }
          },
          onEdit: () {
            Navigator.of(modalContext).pop();
            currentDraftPlan.value = null;
          },
          onTryAnother: () async {
            Navigator.of(modalContext).pop();
            final dayStartTime = authStore.auth?.user.dayStartTime;
            final dayEndTime = authStore.auth?.user.dayEndTime;
            
            try {
              isLoadingPlan.value = true;
              final newDraftPlan = await aiPlanningService.createDraftPlan(
                allTasks: taskStore.tasks,
                dayStartTime: dayStartTime,
                dayEndTime: dayEndTime,
              );
              
              if (context.mounted) {
                _showPlanPreview(context, newDraftPlan, taskStore, authStore, aiPlanningService);
              }
            } catch (e) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(context.l10n.failedToCreateNewPlan(e.toString())),
                    backgroundColor: AppColors.priorityHigh,
                  ),
                );
              }
            } finally {
              isLoadingPlan.value = false;
            }
          },
        ),
      );
    }

    void handleAiPlanMyDay() async {
      if (!authStore.isAuthenticated) {
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (context) => const LoginModal(),
        );
        return;
      }

      final unplannedTasks = plannerStore.unplannedTasks;
      
      if (unplannedTasks.isEmpty) {
        if (context.mounted) {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (context) => NoTasksModal(
              onCreateTask: () {
                navigationService.push(AppRoutes.addTask);
              },
            ),
          );
        }
        return;
      }

      try {
        isLoadingPlan.value = true;
        final dayStartTime = authStore.auth?.user.dayStartTime;
        final dayEndTime = authStore.auth?.user.dayEndTime;
        
        if (plannerStore.hasRange) {
          final rangeDays = plannerStore.selectedRangeDays;
          final multiDayPlan = await aiPlanningService.createDraftPlanForRange(
            allTasks: taskStore.tasks,
            dayStartTime: dayStartTime,
            dayEndTime: dayEndTime,
            dateRange: rangeDays,
          );
          
          currentMultiDayDraftPlan.value = multiDayPlan;
          
          if (context.mounted) {
            _showMultiDayPlanPreview(context, multiDayPlan, taskStore, authStore, aiPlanningService, plannerStore);
          }
        } else {
          final draftPlan = await aiPlanningService.createDraftPlan(
            allTasks: taskStore.tasks,
            dayStartTime: dayStartTime,
            dayEndTime: dayEndTime,
          );
          
          currentDraftPlan.value = draftPlan;
          
          if (context.mounted) {
            _showPlanPreview(context, draftPlan, taskStore, authStore, aiPlanningService);
          }
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(context.l10n.failedToCreatePlan(e.toString())),
              backgroundColor: AppColors.priorityHigh,
            ),
          );
        }
      } finally {
        isLoadingPlan.value = false;
      }
    }

    return Observer(
      builder: (_) {
        if (!authStore.isAuthenticated) {
          return Scaffold(
            backgroundColor: AppColors.background,
            body: SafeArea(
              child: Column(
                children: [
                  const PlannerHeader(),
                  Expanded(
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.lock_outline,
                            size: Responsive.iconSize(context, 64),
                            color: AppColors.textSecondary,
                          ),
                          SizedBox(height: Responsive.spacing(context, 16)),
                          Text(
                            context.l10n.pleaseLoginToAccessPlanner,
                            style: TextStyle(
                              fontSize: Responsive.fontSize(context, 18),
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: Responsive.spacing(context, 8)),
                          Text(
                            context.l10n.loginToViewSchedule,
                            style: TextStyle(
                              fontSize: Responsive.fontSize(context, 14),
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        return Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(
            child: Stack(
              children: [
                Column(
                  children: [
                    PlannerHeader(
                      onAiPlanMyDay: handleAiPlanMyDay,
                    ),
                    Padding(
                      padding: Responsive.horizontalPadding(context),
                      child: DateRangeSelector(plannerStore: plannerStore),
                    ),
                    SizedBox(height: Responsive.spacing(context, 24)),
                    Expanded(
                      child: ValueListenableBuilder<bool>(
                        valueListenable: isDragging,
                        builder: (context, isDraggingValue, child) {
                          return SingleChildScrollView(
                            controller: scrollController,
                            physics: isDraggingValue 
                                ? const NeverScrollableScrollPhysics() 
                                : const ClampingScrollPhysics(),
                            padding: EdgeInsets.only(
                              bottom: Responsive.spacing(context, 200),
                            ),
                            child: child!,
                          );
                        },
                        child: Observer(
                          builder: (_) {
                            if (plannerStore.hasRange) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: plannerStore.selectedRangeDays.map((date) {
                                  final dateKey = DateTime(date.year, date.month, date.day);
                                  final daySchedule = plannerStore.plannedByDate[dateKey];
                                  if (daySchedule == null || daySchedule.isEmpty) {
                                    return Padding(
                                      padding: Responsive.horizontalPadding(context),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding: EdgeInsets.only(
                                              bottom: Responsive.spacing(context, 16),
                                              top: Responsive.spacing(context, 8),
                                            ),
                                            child: Text(
                                              DateFormat('MMM d, yyyy').format(date),
                                              style: TextStyle(
                                                fontSize: Responsive.fontSize(context, 20),
                                                fontWeight: FontWeight.w700,
                                                color: AppColors.textPrimary,
                                              ),
                                            ),
                                          ),
                                          TimelineView(
                                            schedule: [],
                                            taskStore: taskStore,
                                            selectedDate: date,
                                            scrollController: scrollController,
                                            isDraggingNotifier: isDragging,
                                          ),
                                        ],
                                      ),
                                    );
                                  }
                                  return Padding(
                                    padding: Responsive.horizontalPadding(context),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: EdgeInsets.only(
                                            bottom: Responsive.spacing(context, 16),
                                            top: Responsive.spacing(context, 8),
                                          ),
                                          child: Text(
                                            DateFormat('MMM d, yyyy').format(date),
                                            style: TextStyle(
                                              fontSize: Responsive.fontSize(context, 20),
                                              fontWeight: FontWeight.w700,
                                              color: AppColors.textPrimary,
                                            ),
                                          ),
                                        ),
                                        TimelineView(
                                          schedule: daySchedule,
                                          taskStore: taskStore,
                                          selectedDate: date,
                                          scrollController: scrollController,
                                          isDraggingNotifier: isDragging,
                                        ),
                                        SizedBox(height: Responsive.spacing(context, 24)),
                                      ],
                                    ),
                                  );
                                }).toList(),
                              );
                            }
                             else {
                              return Padding(
                                padding: Responsive.horizontalPadding(context),
                                child:  TimelineView(
                                  schedule: plannerStore.schedule,
                                  taskStore: taskStore,
                                  selectedDate: plannerStore.selectedDate,
                                  scrollController: scrollController,
                                  isDraggingNotifier: isDragging,
                                ),
                              );
                            }
                          },
                        ),
                      ),
                    ),
                  ],
                ),
                Observer(
                  builder: (_) {
                    final unplannedTasks = plannerStore.unplannedTasks;
                    return UnscheduledTasksCard(
                      tasks: unplannedTasks,
                      taskStore: taskStore,
                      onQuickSchedule: (task, hour) async {
                        await plannerStore.scheduleTask(task, hour);
                      },
                    );
                  },
                ),
              ],
            ),
          ),
          floatingActionButton: const CreateTaskFAB(),
          floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        );
      },
    );
  }
}

