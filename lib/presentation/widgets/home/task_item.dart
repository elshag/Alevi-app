import 'package:flutter/material.dart';
import '../../../domain/entities/task.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/responsive_text_styles.dart';
import '../../theme/app_colors.dart';
import '../custom_icons.dart';
import '../common/app_card.dart';

class TaskItem extends StatelessWidget {
  final Task task;
  final VoidCallback onTap;
  final VoidCallback? onStart;

  const TaskItem({
    super.key,
    required this.task,
    required this.onTap,
    this.onStart,
  });

  @override
  Widget build(BuildContext context) {
    final isStarted = task.startedAt != null && !task.completed;
    final canStart = !task.completed && task.startedAt == null;

    return GestureDetector(
      onTap: onTap,
      child: AppCard(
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
        child: Row(
          children: [
            Icon(
              task.completed ? CustomIcons.checkCircle : CustomIcons.circle,
              color: task.completed
                  ? AppColors.primary
                  : AppColors.textSecondary,
              size: Responsive.iconSize(context, 24),
            ),
            SizedBox(width: Responsive.spacing(context, 12)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    style: context
                        .responsiveTextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: task.completed
                              ? AppColors.textSecondary
                              : AppColors.textPrimary,
                          height: 1.4,
                        )
                        .copyWith(
                          decoration: task.completed
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                  ),
                  if (isStarted && task.startedAt != null)
                    Padding(
                      padding: EdgeInsets.only(top: Responsive.spacing(context, 4)),
                      child: Row(
                        children: [
                          Icon(
                            CustomIcons.timer,
                            size: Responsive.iconSize(context, 12),
                            color: AppColors.primary,
                          ),
                          SizedBox(width: Responsive.spacing(context, 4)),
                          Text(
                            '${task.totalTimeMinutes} min',
                            style: context.responsiveTextStyle(
                              fontSize: 12,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            if (canStart && onStart != null)
              GestureDetector(
                onTap: () {
                  onStart?.call();
                },
                child: Container(
                  padding: EdgeInsets.all(Responsive.spacing(context, 8)),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(
                      Responsive.borderRadius(context, 8),
                    ),
                  ),
                  child: Icon(
                    CustomIcons.play,
                    color: AppColors.primary,
                    size: Responsive.iconSize(context, 20),
                  ),
                ),
              )
            else if (task.priority == "high" && !task.completed)
              Container(
                width: Responsive.spacing(context, 8),
                height: Responsive.spacing(context, 8),
                decoration: const BoxDecoration(
                  color: AppColors.priorityHigh,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
