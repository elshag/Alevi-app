library planner_screen;

import 'package:alevi/presentation/theme/app_theme.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:intl/intl.dart';
import '../../domain/stores/planner_store.dart';
import '../../domain/stores/auth_store.dart';
import '../../domain/stores/task_store.dart';
import '../../domain/entities/draft_plan.dart';
import '../../core/injection/injection.dart';
import '../../core/services/ai_planning_service.dart';
import '../../core/services/analytics_events.dart';
import '../../core/services/analytics_service.dart';
import '../../core/services/app_navigator.dart';
import '../../core/utils/tracked_bottom_sheet.dart';
import '../navigation/app_router.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/localization_extension.dart';
import '../theme/app_colors.dart';
import '../widgets/planner/timeline_view.dart';
import '../widgets/planner/unscheduled_tasks_card.dart';
import '../widgets/home/date_range_selector.dart';
import '../widgets/planner/ai_plan_preview_modal.dart';
import '../widgets/planner/multi_day_plan_preview_modal.dart';
import '../widgets/planner/plan_success_celebration.dart';
import '../widgets/planner/no_tasks_modal.dart';
import '../widgets/auth/login_modal.dart';
import '../widgets/common/create_task_fab.dart';

part '../widgets/planner/planner_screen_content.dart';

enum PlanPreviewAction { apply, edit, tryAnother }

@RoutePage()
class PlannerPage extends HookWidget {
  PlannerPage({super.key});

  final plannerStore = getIt<PlannerStore>();
  final authStore = getIt<AuthStore>();
  final taskStore = getIt<TaskStore>();
  final aiPlanningService = getIt<AiPlanningService>();
  final analyticsService = getIt<AnalyticsService>();
  final appNavigator = getIt<AppNavigator>();
  @override
  Widget build(BuildContext context) {
    final scrollController = useScrollController();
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
            final scrollOffset =
                (currentHour - 6) * 70.0 + (now.minute / 60) * 70.0;
            scrollController.animateTo(
              scrollOffset.clamp(
                0.0,
                scrollController.position.maxScrollExtent,
              ),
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
            appNavigator.pop();
          },
        ),
      );
    }

    Future<void> _showMultiDayPlanPreview(
      BuildContext context,
      MultiDayDraftPlan multiDayPlan,
    ) async {
      final action = await showTrackedModalBottomSheet<PlanPreviewAction>(
        context: context,
        modalName: 'multi_day_plan_preview_modal_sheet',
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (modalContext) => MultiDayPlanPreviewModal(
          multiDayPlan: multiDayPlan,
          onApply: () => appNavigator.pop(result: PlanPreviewAction.apply),
          onEdit: () => appNavigator.pop(result: PlanPreviewAction.edit),
          onTryAnother: () =>
              appNavigator.pop(result: PlanPreviewAction.tryAnother),
        ),
      );

      if (!context.mounted || action == null) return;

      switch (action) {
        case PlanPreviewAction.apply:
          await plannerStore.applyMultiDayDraftPlan(multiDayPlan);
          currentMultiDayDraftPlan.value = null;
          _showCelebration(context, multiDayPlan.totalPlannedTasks);
          break;
        case PlanPreviewAction.edit:
          currentMultiDayDraftPlan.value = null;
          break;
        case PlanPreviewAction.tryAnother:
          try {
            final newMultiDayPlan = await plannerStore.createMultiDayDraftPlan(
              authStore: authStore,
              aiPlanningService: aiPlanningService,
            );
            currentMultiDayDraftPlan.value = newMultiDayPlan;
            await _showMultiDayPlanPreview(context, newMultiDayPlan);
          } catch (e) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(context.l10n.failedToCreateNewPlan(e.toString())),
                backgroundColor: AppColors.priorityHigh,
              ),
            );
          }
          break;
      }
    }

    Future<void> _showPlanPreview(
      BuildContext context,
      DraftPlan draftPlan,
    ) async {
      final action = await showTrackedModalBottomSheet<PlanPreviewAction>(
        context: context,
        modalName: 'ai_plan_preview_modal_sheet',
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (modalContext) => AiPlanPreviewModal(
          draftPlan: draftPlan,
          onApply: () => appNavigator.pop(result: PlanPreviewAction.apply),
          onEdit: () => appNavigator.pop(result: PlanPreviewAction.edit),
          onTryAnother: () =>
              appNavigator.pop(result: PlanPreviewAction.tryAnother),
        ),
      );

      if (!context.mounted || action == null) return;

      switch (action) {
        case PlanPreviewAction.apply:
          await plannerStore.applyDraftPlan(draftPlan);
          currentDraftPlan.value = null;
          _showCelebration(context, draftPlan.totalPlannedTasks);
          break;
        case PlanPreviewAction.edit:
          currentDraftPlan.value = null;
          break;
        case PlanPreviewAction.tryAnother:
          try {
            final newDraftPlan = await plannerStore.createDraftPlanForToday(
              authStore: authStore,
              aiPlanningService: aiPlanningService,
            );
            currentDraftPlan.value = newDraftPlan;
            await _showPlanPreview(context, newDraftPlan);
          } catch (e) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(context.l10n.failedToCreateNewPlan(e.toString())),
                backgroundColor: AppColors.priorityHigh,
              ),
            );
          }
          break;
      }
    }

    void handleAiPlanMyDay() async {
      if (!authStore.isAuthenticated) {
        showTrackedModalBottomSheet(
          context: context,
          modalName: 'login_modal_sheet',
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (context) => const LoginModal(),
        );
        return;
      }

      final unplannedTasks = plannerStore.unplannedTasks;

      if (unplannedTasks.isEmpty) {
        if (context.mounted) {
          showTrackedModalBottomSheet(
            context: context,
            modalName: 'no_tasks_modal_sheet',
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (context) => NoTasksModal(
              onCreateTask: () {
                appNavigator.push(AddTaskRoute());
              },
            ),
          );
        }
        return;
      }

      try {
        if (plannerStore.hasRange) {
          final multiDayPlan = await plannerStore.createMultiDayDraftPlan(
            authStore: authStore,
            aiPlanningService: aiPlanningService,
          );
          analyticsService.logEvent(
            name: AnalyticsEvents.planGenerated,
            parameters: {AnalyticsParams.planType: 'multi_day'},
          );
          final hasOverload =
              multiDayPlan.explanations.any(
                (e) =>
                    e.toLowerCase().contains('overbooked') ||
                    e.toLowerCase().contains('overload'),
              ) ||
              multiDayPlan.unplannedTasks.isNotEmpty;
          if (hasOverload) {
            analyticsService.logEvent(
              name: AnalyticsEvents.overloadDetected,
              parameters: {AnalyticsParams.planType: 'multi_day'},
            );
          }

          currentMultiDayDraftPlan.value = multiDayPlan;

          if (context.mounted) {
            _showMultiDayPlanPreview(context, multiDayPlan);
          }
        } else {
          final draftPlan = await plannerStore.createDraftPlanForToday(
            authStore: authStore,
            aiPlanningService: aiPlanningService,
          );
          analyticsService.logEvent(
            name: AnalyticsEvents.planGenerated,
            parameters: {AnalyticsParams.planType: 'single_day'},
          );
          final hasOverload =
              draftPlan.explanations.any(
                (e) =>
                    e.toLowerCase().contains('overbooked') ||
                    e.toLowerCase().contains('overload'),
              ) ||
              draftPlan.unplannedTasks.isNotEmpty;
          if (hasOverload) {
            analyticsService.logEvent(
              name: AnalyticsEvents.overloadDetected,
              parameters: {AnalyticsParams.planType: 'single_day'},
            );
          }

          currentDraftPlan.value = draftPlan;

          if (context.mounted) {
            _showPlanPreview(context, draftPlan);
          }
        }
      } catch (e) {
        analyticsService.logEvent(
          name: AnalyticsEvents.planFailed,
          parameters: {AnalyticsParams.reason: e.toString()},
        );
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(context.l10n.failedToCreatePlan(e.toString())),
              backgroundColor: AppColors.priorityHigh,
            ),
          );
        }
      }
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: PlannerContent(
          scrollController: scrollController,
          isDragging: isDragging,
          onAiPlanMyDay: handleAiPlanMyDay,
        ),
      ),
      floatingActionButton: const CreateTaskFAB(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
