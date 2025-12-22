import 'package:flutter/material.dart';
import '../../../domain/entities/task.dart';
import '../../../domain/stores/task_store.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/responsive_text_styles.dart';
import '../../../core/utils/localization_extension.dart';
import '../../theme/app_colors.dart';
import '../common/app_card.dart';
import '../custom_icons.dart';

class UnplannedTasksSection extends StatelessWidget {
  final List<Task> tasks;
  final TaskStore taskStore;

  const UnplannedTasksSection({
    super.key,
    required this.tasks,
    required this.taskStore,
  });

  @override
  Widget build(BuildContext context) {
    if (tasks.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: EdgeInsets.only(bottom: Responsive.spacing(context, 24)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                CustomIcons.inbox,
                color: AppColors.textSecondary,
                size: Responsive.iconSize(context, 20),
              ),
              SizedBox(width: Responsive.spacing(context, 8)),
              Text(
                context.l10n.unplannedTasks,
                style: context.responsiveTextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          SizedBox(height: Responsive.spacing(context, 16)),
          ...tasks.map(
            (task) => _UnplannedTaskItem(
              task: task,
              taskStore: taskStore,
            ),
          ),
        ],
      ),
    );
  }
}

class _UnplannedTaskItem extends StatelessWidget {
  final Task task;
  final TaskStore taskStore;

  const _UnplannedTaskItem({
    required this.task,
    required this.taskStore,
  });

  @override
  Widget build(BuildContext context) {
    return LongPressDraggable<Task>(
      data: task,
      feedback: Material(
        elevation: 8,
        borderRadius: BorderRadius.circular(
          Responsive.borderRadius(context, 16),
        ),
        child: Opacity(
          opacity: 0.8,
          child: AppCard(
            padding: EdgeInsets.all(Responsive.spacing(context, 16)),
            borderRadius: Responsive.borderRadius(context, 16),
            child: SizedBox(
              width: MediaQuery.of(context).size.width * 0.8,
              child: Row(
                children: [
                  Icon(
                    CustomIcons.circle,
                    color: AppColors.textSecondary,
                    size: Responsive.iconSize(context, 24),
                  ),
                  SizedBox(width: Responsive.spacing(context, 12)),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          task.title,
                          style: context.responsiveTextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        if (task.description != null && task.description!.isNotEmpty) ...[
                          SizedBox(height: Responsive.spacing(context, 4)),
                          Text(
                            task.description!,
                            style: context.responsiveTextStyle(
                              fontSize: 13,
                              color: AppColors.textSecondary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      childWhenDragging: Opacity(
        opacity: 0.3,
        child: _buildTaskCard(context),
      ),
      child: _buildTaskCard(context),
    );
  }

  Widget _buildTaskCard(BuildContext context) {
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
      child: Row(
        children: [
          Icon(
            CustomIcons.circle,
            color: AppColors.textSecondary,
            size: Responsive.iconSize(context, 24),
          ),
          SizedBox(width: Responsive.spacing(context, 12)),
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
                if (task.description != null && task.description!.isNotEmpty) ...[
                  SizedBox(height: Responsive.spacing(context, 4)),
                  Text(
                    task.description!,
                    style: context.responsiveTextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                if (task.estimate != null) ...[
                  SizedBox(height: Responsive.spacing(context, 4)),
                  Row(
                    children: [
                      Icon(
                        CustomIcons.clock,
                        size: Responsive.iconSize(context, 14),
                        color: AppColors.textSecondary,
                      ),
                      SizedBox(width: Responsive.spacing(context, 4)),
                      Text(
                        '${task.estimate} ${context.l10n.minutes}',
                        style: context.responsiveTextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          Icon(
            Icons.drag_handle,
            color: AppColors.textSecondary,
            size: Responsive.iconSize(context, 20),
          ),
        ],
      ),
    );
  }
}

