part of planner_screen;

class PlannerContent extends StatelessWidget {
  final PlannerStore plannerStore;
  final TaskStore taskStore;
  final ScrollController scrollController;
  final ValueNotifier<bool> isDragging;
  final VoidCallback onAiPlanMyDay;

  const PlannerContent({
    required this.plannerStore,
    required this.taskStore,
    required this.scrollController,
    required this.isDragging,
    required this.onAiPlanMyDay,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Column(
          children: [
            PlannerHeader(onAiPlanMyDay: onAiPlanMyDay),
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
                          final dateKey = DateTime(
                            date.year,
                            date.month,
                            date.day,
                          );
                          final daySchedule =
                              plannerStore.plannedByDate[dateKey];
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
                                        fontSize: Responsive.fontSize(
                                          context,
                                          20,
                                        ),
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
                                      fontSize: Responsive.fontSize(
                                        context,
                                        20,
                                      ),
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
                                SizedBox(
                                  height: Responsive.spacing(context, 24),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      );
                    } else {
                      return Padding(
                        padding: Responsive.horizontalPadding(context),
                        child: TimelineView(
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
    );
  }
}
