import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../domain/stores/planner_store.dart';
import '../../domain/stores/auth_store.dart';
import '../../domain/stores/task_store.dart';
import '../../domain/stores/active_hours_card_store.dart';
import '../../domain/entities/draft_plan.dart';
import '../../domain/entities/task_status.dart';
import '../../core/injection/injection.dart';
import '../../core/services/ai_planning_service.dart';
import '../../core/services/active_hours_service.dart';
import '../../core/services/navigation_service.dart';
import '../../core/constants/app_routes.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/localization_extension.dart';
import '../theme/app_colors.dart';
import '../widgets/planner/planner_header.dart';
import '../widgets/planner/calendar_strip.dart';
import '../widgets/planner/ai_insight_card.dart';
import '../widgets/planner/schedule_section.dart';
import '../widgets/planner/unplanned_tasks_banner.dart';
import '../widgets/planner/unplanned_tasks_section.dart';
import '../widgets/planner/drag_scroll_listener.dart';
import '../widgets/planner/active_hours_card.dart';
import '../widgets/planner/ai_plan_preview_modal.dart';
import '../widgets/planner/plan_success_celebration.dart';
import '../widgets/planner/no_tasks_modal.dart';
import '../widgets/auth/login_modal.dart';

class PlannerScreen extends HookWidget {
  final PlannerStore plannerStore;

  const PlannerScreen({super.key, required this.plannerStore});

  @override
  Widget build(BuildContext context) {
    final authStore = getIt<AuthStore>();
    final taskStore = getIt<TaskStore>();
    final aiPlanningService = getIt<AiPlanningService>();
    final activeHoursService = getIt<ActiveHoursService>();
    final navigationService = getIt<NavigationService>();
    final cardStore = useMemoized(() => ActiveHoursCardStore());
    final scrollController = useScrollController();
    final dates = useMemoized(() => List.generate(7, (i) {
      return DateTime.now().subtract(Duration(days: 3 - i));
    }));
    final isLoadingPlan = useState(false);
    final currentDraftPlan = useState<DraftPlan?>(null);

    useEffect(() {
      void resetOnLogin() {
        if (authStore.isAuthenticated && authStore.auth != null) {
          final userId = authStore.auth!.user.id;
          activeHoursService.resetActiveHoursCardDismissalForUser(userId);
        }
      }

      WidgetsBinding.instance.addPostFrameCallback((_) {
        resetOnLogin();
      });

      return null;
    }, [authStore.isAuthenticated, authStore.auth?.user.id]);

    useEffect(() {
      void checkAuth() {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!authStore.isAuthenticated) {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (context) => const LoginModal(),
            );
          }
        });
      }

      WidgetsBinding.instance.addPostFrameCallback((_) {
        checkAuth();
        checkActiveHoursCardVisibility(
          authStore: authStore,
          activeHoursService: activeHoursService,
          cardStore: cardStore,
        );
      });

      return null;
    }, []);

    useEffect(() {
      Timer? timer;
      
      if (cardStore.shouldRecheck && authStore.isAuthenticated && !authStore.hasDayRangeConfigured) {
        timer = Timer(const Duration(minutes: 1), () {
          checkActiveHoursCardVisibility(
            authStore: authStore,
            activeHoursService: activeHoursService,
            cardStore: cardStore,
          );
        });
      }

      return () => timer?.cancel();
    }, [cardStore.shouldRecheck, authStore.isAuthenticated, authStore.hasDayRangeConfigured]);

    final handleDismiss = useMemoized(() => () async {
      final userId = authStore.auth?.user.id;
      await activeHoursService.dismissActiveHoursCard(userId);
      cardStore.dismiss();
    }, [activeHoursService, cardStore, authStore.auth?.user.id]);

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
                    content: Text('Failed to create new plan: $e'),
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

      // TEMPORARY: Commented out for testing draft flow
      // final userType = authStore.auth?.user.userType ?? UserType.regular;
      // if (userType != UserType.pro) {
      //   navigationService.push(AppRoutes.paywall);
      //   return;
      // }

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
        
        final draftPlan = await aiPlanningService.createDraftPlan(
          allTasks: taskStore.tasks,
          dayStartTime: dayStartTime,
          dayEndTime: dayEndTime,
        );
        
        currentDraftPlan.value = draftPlan;
        
        if (context.mounted) {
          _showPlanPreview(context, draftPlan, taskStore, authStore, aiPlanningService);
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to create plan: $e'),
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
            child: Column(
              children: [
                PlannerHeader(
                  onAiPlanMyDay: handleAiPlanMyDay,
                ),
                CalendarStrip(plannerStore: plannerStore, dates: dates),
                SizedBox(height: Responsive.spacing(context, 24)),
                Expanded(
                  child: DragScrollListener(
                    scrollController: scrollController,
                    scrollThreshold: 80.0,
                    scrollSpeed: 15.0,
                    child: CustomScrollView(
                      controller: scrollController,
                      physics: const AlwaysScrollableScrollPhysics(),
                      slivers: [
                        SliverPadding(
                          padding: Responsive.horizontalPadding(context),
                          sliver: SliverList(
                            delegate: SliverChildListDelegate([
                              Observer(
                                builder: (_) {
                                  final unplannedTasks = plannerStore.unplannedTasks;
                                  return Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      if (unplannedTasks.isNotEmpty)
                                        UnplannedTasksBanner(
                                          unplannedTasks: unplannedTasks,
                                        ),
                                      if (unplannedTasks.isNotEmpty)
                                        UnplannedTasksSection(
                                          tasks: unplannedTasks,
                                          taskStore: taskStore,
                                        ),
                                    ],
                                  );
                                },
                              ),
                              Observer(
                                builder: (_) {
                                  final hasDayRangeConfigured = authStore.hasDayRangeConfigured;
                                  
                                  if (hasDayRangeConfigured && cardStore.showCard) {
                                    WidgetsBinding.instance.addPostFrameCallback((_) {
                                      checkActiveHoursCardVisibility(
                                        authStore: authStore,
                                        activeHoursService: activeHoursService,
                                        cardStore: cardStore,
                                      );
                                    });
                                  }
                                  
                                  if (!cardStore.isCheckingVisibility && 
                                      cardStore.showCard && 
                                      !hasDayRangeConfigured) {
                                    return ActiveHoursCard(
                                      onDismiss: handleDismiss,
                                    );
                                  }
                                  return const SizedBox.shrink();
                                },
                              ),
                              const AiInsightCard(),
                              Observer(
                                builder: (_) => Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: plannerStore.schedule
                                      .map(
                                        (section) => ScheduleSection(
                                          section: section,
                                          taskStore: taskStore,
                                        ),
                                      )
                                      .toList(),
                                ),
                              ),
                              SizedBox(height: Responsive.spacing(context, 100)),
                            ]),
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
      },
    );
  }
}

Future<void> checkActiveHoursCardVisibility({
  required AuthStore authStore,
  required ActiveHoursService activeHoursService,
  required ActiveHoursCardStore cardStore,
}) async {
  if (!authStore.isAuthenticated || authStore.auth == null) {
    cardStore.setIsCheckingVisibility(false);
    cardStore.setShowCard(false);
    return;
  }

  final userId = authStore.auth!.user.id;
  final hasDayRangeConfigured = authStore.hasDayRangeConfigured;

  if (hasDayRangeConfigured) {
    cardStore.updateVisibility(
      hasDismissed: true,
      hasDayRangeConfigured: true,
    );
    return;
  }

  final hasDismissed = await activeHoursService.hasDismissedActiveHoursCard(userId);

  cardStore.updateVisibility(
    hasDismissed: hasDismissed,
    hasDayRangeConfigured: false,
  );
}
