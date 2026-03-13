part of multi_day_plan_preview_modal;

class _MultiDayPlanDay extends StatelessWidget {
  final DateTime date;
  final DraftPlan plan;

  const _MultiDayPlanDay({required this.date, required this.plan});

  @override
  Widget build(BuildContext context) {
    final dateStr = DateFormat('MMM d, yyyy').format(date);
    final morningTasks = plan.tasksByBlock[PlannedBlock.morning] ?? [];
    final afternoonTasks = plan.tasksByBlock[PlannedBlock.afternoon] ?? [];
    final eveningTasks = plan.tasksByBlock[PlannedBlock.evening] ?? [];
    final totalTasks =
        morningTasks.length + afternoonTasks.length + eveningTasks.length;

    int totalMinutes = 0;
    for (final task in morningTasks) {
      totalMinutes += task.task.estimate ?? 60;
    }
    for (final task in afternoonTasks) {
      totalMinutes += task.task.estimate ?? 60;
    }
    for (final task in eveningTasks) {
      totalMinutes += task.task.estimate ?? 60;
    }

    return Container(
      margin: EdgeInsets.only(bottom: Responsive.spacing(context, 16)),
      padding: EdgeInsets.all(Responsive.spacing(context, 16)),
      decoration: BoxDecoration(
        color: AppColors.border.withOpacity(0.1),
        borderRadius: BorderRadius.circular(
          Responsive.borderRadius(context, 12),
        ),
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                dateStr,
                style: context.responsiveTextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                '$totalTasks tasks • ${_formatMinutes(totalMinutes)}',
                style: context.responsiveTextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          SizedBox(height: Responsive.spacing(context, 12)),
          if (morningTasks.isNotEmpty)
            _MultiDayPlanPeriod(
              title: context.l10n.morning,
              tasks: morningTasks,
              color: AppColors.morningColor,
            ),
          if (afternoonTasks.isNotEmpty) ...[
            SizedBox(height: Responsive.spacing(context, 8)),
            _MultiDayPlanPeriod(
              title: context.l10n.afternoon,
              tasks: afternoonTasks,
              color: AppColors.afternoonColor,
            ),
          ],
          if (eveningTasks.isNotEmpty) ...[
            SizedBox(height: Responsive.spacing(context, 8)),
            _MultiDayPlanPeriod(
              title: context.l10n.evening,
              tasks: eveningTasks,
              color: AppColors.eveningColor,
            ),
          ],
        ],
      ),
    );
  }

  String _formatMinutes(int minutes) {
    if (minutes < 60) {
      return '$minutes min';
    }
    final hours = minutes ~/ 60;
    final mins = minutes % 60;
    if (mins == 0) {
      return '$hours ${hours == 1 ? 'hr' : 'hrs'}';
    }
    return '$hours ${hours == 1 ? 'hr' : 'hrs'} $mins min';
  }
}
