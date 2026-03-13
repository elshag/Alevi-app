part of multi_day_plan_preview_modal;

class _MultiDayPlanPeriod extends StatelessWidget {
  final String title;
  final List<PlannedTaskItem> tasks;
  final Color color;

  const _MultiDayPlanPeriod({
    required this.title,
    required this.tasks,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: Responsive.spacing(context, 4),
          height: Responsive.spacing(context, 40),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        SizedBox(width: Responsive.spacing(context, 8)),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: context.responsiveTextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
              SizedBox(height: Responsive.spacing(context, 4)),
              ...tasks.map(
                (item) => Padding(
                  padding: EdgeInsets.only(
                    bottom: Responsive.spacing(context, 4),
                  ),
                  child: Text(
                    '• ${item.task.title}',
                    style: context.responsiveTextStyle(
                      fontSize: 12,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
