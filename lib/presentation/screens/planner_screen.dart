import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../domain/stores/planner_store.dart';
import '../../domain/stores/auth_store.dart';
import '../../domain/stores/task_store.dart';
import '../../domain/stores/subscription_store.dart';
import '../../core/injection/injection.dart';
import '../../core/services/ai_planning_service.dart';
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
import '../widgets/auth/login_modal.dart';

class PlannerScreen extends StatefulWidget {
  final PlannerStore plannerStore;

  const PlannerScreen({super.key, required this.plannerStore});

  @override
  State<PlannerScreen> createState() => _PlannerScreenState();
}

class _PlannerScreenState extends State<PlannerScreen> {
  final _authStore = getIt<AuthStore>();
  final _taskStore = getIt<TaskStore>();
  final _subscriptionStore = getIt<SubscriptionStore>();
  final _aiPlanningService = getIt<AiPlanningService>();
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkAuthentication();
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _checkAuthentication() {
    if (!_authStore.isAuthenticated && mounted) {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (context) => const LoginModal(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final dates = List.generate(7, (i) {
      return DateTime.now().subtract(Duration(days: 3 - i));
    });

    return Observer(
      builder: (_) {
        if (!_authStore.isAuthenticated) {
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
                const PlannerHeader(),
                CalendarStrip(plannerStore: widget.plannerStore, dates: dates),
                SizedBox(height: Responsive.spacing(context, 24)),
                Expanded(
                  child: DragScrollListener(
                    scrollController: _scrollController,
                    scrollThreshold: 80.0,
                    scrollSpeed: 15.0,
                    child: CustomScrollView(
                      controller: _scrollController,
                      physics: const AlwaysScrollableScrollPhysics(),
                      slivers: [
                        SliverPadding(
                          padding: Responsive.horizontalPadding(context),
                          sliver: SliverList(
                            delegate: SliverChildListDelegate([
                              Observer(
                                builder: (_) {
                                  final unplannedTasks = widget.plannerStore.unplannedTasks;
                                  return Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      if (unplannedTasks.isNotEmpty)
                                        UnplannedTasksBanner(
                                          unplannedTasks: unplannedTasks,
                                          taskStore: _taskStore,
                                          aiPlanningService: _aiPlanningService,
                                          subscriptionStore: _subscriptionStore,
                                          onPlanningComplete: () {
                                            setState(() {});
                                          },
                                        ),
                                      if (unplannedTasks.isNotEmpty)
                                        UnplannedTasksSection(
                                          tasks: unplannedTasks,
                                          taskStore: _taskStore,
                                        ),
                                    ],
                                  );
                                },
                              ),
                              const AiInsightCard(),
                              Observer(
                                builder: (_) => Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: widget.plannerStore.schedule
                                      .map(
                                        (section) => ScheduleSection(
                                          section: section,
                                          taskStore: _taskStore,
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
