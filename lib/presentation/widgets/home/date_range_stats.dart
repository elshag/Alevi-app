import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../../domain/stores/planner_store.dart';
import '../../../domain/entities/task_status.dart';
import '../../../core/utils/responsive.dart';
import '../../theme/app_colors.dart';
import 'date_range_stat_card.dart';

class DateRangeStats extends StatelessWidget {
  final PlannerStore plannerStore;

  const DateRangeStats({
    super.key,
    required this.plannerStore,
  });

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) {
        if (!plannerStore.hasRange) {
          return const SizedBox.shrink();
        }

        final scheduledCount = plannerStore.schedule.expand((s) => s.tasks).length;
        final unplannedCount = plannerStore.unplannedTasks.length;
        final doneCount = plannerStore.schedule
            .expand((s) => s.tasks)
            .where((t) => t.task?.status == TaskStatus.completed)
            .length;

        return Row(
          children: [
            Expanded(
              child: DateRangeStatCard(
                label: 'SCHEDULED',
                value: scheduledCount.toString(),
                color: AppColors.primary,
                backgroundColor: AppColors.lightBlue,
              ),
            ),
            SizedBox(width: Responsive.spacing(context, 12)),
            Expanded(
              child: DateRangeStatCard(
                label: 'UNPLANNED',
                value: unplannedCount.toString(),
                color: AppColors.priorityMedium,
                backgroundColor: const Color(0xFFFEF3C7),
              ),
            ),
            SizedBox(width: Responsive.spacing(context, 12)),
            Expanded(
              child: DateRangeStatCard(
                label: 'DONE',
                value: doneCount.toString(),
                color: AppColors.priorityLow,
                backgroundColor: const Color(0xFFF0FDF4),
              ),
            ),
          ],
        );
      },
    );
  }
}
