import 'package:flutter/material.dart';
import '../../../domain/entities/schedule_item.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/responsive_text_styles.dart';
import '../../theme/app_colors.dart';
import '../custom_icons.dart';
import '../common/app_card.dart';

class ScheduleSection extends StatelessWidget {
  final SchedulePeriod section;

  const ScheduleSection({super.key, required this.section});

  @override
  Widget build(BuildContext context) {
    final icon = _getIconForPeriod(section.period);
    final sectionColor = _getColorForPeriod(section.color);

    return Padding(
      padding: EdgeInsets.only(bottom: Responsive.spacing(context, 24)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: Responsive.iconSize(context, 40),
                height: Responsive.iconSize(context, 40),
                decoration: BoxDecoration(
                  color: sectionColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(
                    Responsive.iconSize(context, 20),
                  ),
                ),
                child: Icon(
                  icon,
                  color: sectionColor,
                  size: Responsive.iconSize(context, 20),
                ),
              ),
              SizedBox(width: Responsive.spacing(context, 12)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      section.period,
                      style: context.responsiveTextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(height: Responsive.spacing(context, 2)),
                    Text(
                      section.time,
                      style: context.responsiveTextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: Responsive.spacing(context, 16)),
          ...section.tasks.map(
            (task) => _ScheduleTaskItem(task: task, sectionColor: sectionColor),
          ),
        ],
      ),
    );
  }

  IconData _getIconForPeriod(String period) {
    switch (period) {
      case "Morning":
        return CustomIcons.sun;
      case "Afternoon":
        return CustomIcons.sunset;
      case "Evening":
        return CustomIcons.moon;
      default:
        return CustomIcons.sun;
    }
  }

  Color _getColorForPeriod(String colorHex) {
    switch (colorHex) {
      case "#FCD34D":
        return AppColors.morningColor;
      case "#FB923C":
        return AppColors.afternoonColor;
      case "#818CF8":
        return AppColors.eveningColor;
      default:
        return AppColors.primary;
    }
  }
}

class _ScheduleTaskItem extends StatelessWidget {
  final ScheduleTask task;
  final Color sectionColor;

  const _ScheduleTaskItem({required this.task, required this.sectionColor});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: EdgeInsets.all(Responsive.spacing(context, 16)),
      margin: EdgeInsets.only(bottom: Responsive.spacing(context, 12)),
      borderRadius: Responsive.borderRadius(context, 16),
      boxShadow: [
        BoxShadow(
          color: AppColors.primary.withOpacity(0.04),
          offset: const Offset(0, 2),
          blurRadius: 8,
        ),
      ],
      child: Container(
        decoration: BoxDecoration(
          border: Border(left: BorderSide(color: sectionColor, width: 4)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    style: context.responsiveTextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: Responsive.spacing(context, 4)),
                  Text(
                    '${task.time} • ${task.duration}',
                    style: context.responsiveTextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              CustomIcons.chevronRight,
              color: AppColors.textSecondary,
              size: Responsive.iconSize(context, 20),
            ),
          ],
        ),
      ),
    );
  }
}
