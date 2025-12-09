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

  const TaskItem({super.key, required this.task, required this.onTap});

  @override
  Widget build(BuildContext context) {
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
              child: Text(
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
            ),
            if (task.priority == "high" && !task.completed)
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
