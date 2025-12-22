import 'package:flutter/material.dart';
import '../../../domain/entities/schedule_item.dart';
import '../../../domain/entities/task.dart';
import '../../../domain/entities/task_status.dart';
import '../../../domain/stores/task_store.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/responsive_text_styles.dart';
import '../../../core/utils/localization_extension.dart';
import '../../theme/app_colors.dart';
import '../custom_icons.dart';
import '../common/app_card.dart';

class ScheduleSection extends StatelessWidget {
  final SchedulePeriod section;
  final TaskStore taskStore;

  const ScheduleSection({
    super.key,
    required this.section,
    required this.taskStore,
  });

  @override
  Widget build(BuildContext context) {
    final icon = _getIconForPeriod(section.plannedBlock);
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
                      _getLocalizedPeriodName(context, section.plannedBlock),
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
          DragTarget<Task>(
            onAccept: (task) {
              _handleTaskDrop(task, section.plannedBlock);
            },
            builder: (context, candidateData, rejectedData) {
              final isHighlighted = candidateData.isNotEmpty;
              return Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                    Responsive.borderRadius(context, 16),
                  ),
                  border: isHighlighted
                      ? Border.all(
                          color: sectionColor,
                          width: 2,
                        )
                      : null,
                  color: isHighlighted
                      ? sectionColor.withOpacity(0.1)
                      : Colors.transparent,
                ),
                padding: isHighlighted
                    ? EdgeInsets.all(Responsive.spacing(context, 8))
                    : EdgeInsets.zero,
                child: Column(
                  children: [
                    ...section.tasks.map(
                      (task) => _ScheduleTaskItem(
                        task: task,
                        sectionColor: sectionColor,
                        taskStore: taskStore,
                      ),
                    ),
                    if (section.tasks.isEmpty)
                      Container(
                        padding: EdgeInsets.all(Responsive.spacing(context, 24)),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: AppColors.border,
                            style: BorderStyle.solid,
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(
                            Responsive.borderRadius(context, 12),
                          ),
                        ),
                        child: Center(
                          child: Text(
                            isHighlighted
                                ? context.l10n.dropTaskHere
                                : context.l10n.dragTasksHere,
                            style: context.responsiveTextStyle(
                              fontSize: 14,
                              color: isHighlighted
                                  ? sectionColor
                                  : AppColors.textSecondary,
                              fontWeight: isHighlighted
                                  ? FontWeight.w600
                                  : FontWeight.normal,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  IconData _getIconForPeriod(PlannedBlock period) {
    switch (period) {
      case PlannedBlock.morning:
        return CustomIcons.sun;
      case PlannedBlock.afternoon:
        return CustomIcons.sunset;
      case PlannedBlock.evening:
        return CustomIcons.moon;
    }
  }

  String _getLocalizedPeriodName(BuildContext context, PlannedBlock period) {
    final l10n = context.l10n;
    switch (period) {
      case PlannedBlock.morning:
        return l10n.morning;
      case PlannedBlock.afternoon:
        return l10n.afternoon;
      case PlannedBlock.evening:
        return l10n.evening;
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

  void _handleTaskDrop(Task task, PlannedBlock plannedBlock) {
    if (task.plannedBlock != plannedBlock) {
      taskStore.planTask(task.id, plannedBlock, estimate: task.estimate);
    }
  }
}

class _ScheduleTaskItem extends StatelessWidget {
  final ScheduleTask task;
  final Color sectionColor;
  final TaskStore taskStore;

  const _ScheduleTaskItem({
    required this.task,
    required this.sectionColor,
    required this.taskStore,
  });

  @override
  Widget build(BuildContext context) {
    final canDrag = task.task != null && task.task!.status != TaskStatus.inProgress;
    
    final taskCard = AppCard(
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
            if (canDrag)
              Icon(
                Icons.drag_handle,
                color: AppColors.textSecondary,
                size: Responsive.iconSize(context, 20),
              )
            else
              Icon(
                CustomIcons.chevronRight,
                color: AppColors.textSecondary,
                size: Responsive.iconSize(context, 20),
              ),
          ],
        ),
      ),
    );

    if (!canDrag || task.task == null) {
      return taskCard;
    }

    return LongPressDraggable<Task>(
      data: task.task!,
      feedback: Material(
        elevation: 8,
        borderRadius: BorderRadius.circular(
          Responsive.borderRadius(context, 16),
        ),
        child: Opacity(
          opacity: 0.8,
          child: SizedBox(
            width: MediaQuery.of(context).size.width * 0.85,
            child: taskCard,
          ),
        ),
      ),
      childWhenDragging: Opacity(
        opacity: 0.3,
        child: taskCard,
      ),
      child: taskCard,
    );
  }
}
