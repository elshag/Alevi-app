import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../domain/stores/task_store.dart';
import '../../domain/entities/task.dart';
import '../../core/injection/injection.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/localization_extension.dart';
import '../theme/app_colors.dart';
import '../widgets/custom_icons.dart';
import 'package:intl/intl.dart';

class TasksStoryScreen extends StatelessWidget {
  const TasksStoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final taskStore = getIt<TaskStore>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: AppColors.textPrimary,
            size: Responsive.iconSize(context, 24),
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          context.l10n.tasksStory,
          style: TextStyle(
            fontSize: Responsive.fontSize(context, 20),
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        centerTitle: true,
      ),
      body: Observer(
        builder: (_) {
          final completedTasks = taskStore.tasks
              .where((task) => task.completed)
              .toList()
            ..sort((a, b) {
              final aDate = a.updatedAt ?? a.createdAt ?? DateTime(1970);
              final bDate = b.updatedAt ?? b.createdAt ?? DateTime(1970);
              return bDate.compareTo(aDate);
            });

          if (completedTasks.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    CustomIcons.checkCircle,
                    size: Responsive.iconSize(context, 80),
                    color: AppColors.textSecondary,
                  ),
                  SizedBox(height: Responsive.spacing(context, 24)),
                  Text(
                    context.l10n.noCompletedTasksYet,
                    style: TextStyle(
                      fontSize: Responsive.fontSize(context, 20),
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: Responsive.spacing(context, 8)),
                  Text(
                    context.l10n.completeSomeTasks,
                    style: TextStyle(
                      fontSize: Responsive.fontSize(context, 16),
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: Responsive.horizontalPadding(context).copyWith(
              top: Responsive.spacing(context, 16),
              bottom: Responsive.spacing(context, 40),
            ),
            itemCount: completedTasks.length,
            itemBuilder: (context, index) {
              final task = completedTasks[index];
              return _TaskStoryCard(task: task);
            },
          );
        },
      ),
    );
  }
}

class _TaskStoryCard extends StatelessWidget {
  final Task task;

  const _TaskStoryCard({required this.task});

  Color _getPriorityColor(String priority) {
    switch (priority.toLowerCase()) {
      case 'high':
        return AppColors.priorityHigh;
      case 'medium':
        return AppColors.priorityMedium;
      case 'low':
        return AppColors.priorityLow;
      default:
        return AppColors.priorityMedium;
    }
  }

  String _formatDate(DateTime? date, BuildContext context) {
    if (date == null) return context.l10n.noDate;
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      return context.l10n.today;
    } else if (difference.inDays == 1) {
      return context.l10n.yesterday;
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return DateFormat('MMM dd, yyyy').format(date);
    }
  }

  @override
  Widget build(BuildContext context) {
    final completionDate = task.updatedAt ?? task.createdAt;
    final priorityColor = _getPriorityColor(task.priority);

    return Container(
      margin: EdgeInsets.only(bottom: Responsive.spacing(context, 16)),
      padding: EdgeInsets.all(Responsive.spacing(context, 20)),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(
          Responsive.borderRadius(context, 16),
        ),
        border: Border.all(
          color: AppColors.border,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(Responsive.spacing(context, 8)),
                decoration: BoxDecoration(
                  color: priorityColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(
                    Responsive.borderRadius(context, 8),
                  ),
                ),
                child: Icon(
                  CustomIcons.checkCircle,
                  color: priorityColor,
                  size: Responsive.iconSize(context, 20),
                ),
              ),
              SizedBox(width: Responsive.spacing(context, 12)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      task.title,
                      style: TextStyle(
                        fontSize: Responsive.fontSize(context, 18),
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    if (task.description != null &&
                        task.description!.isNotEmpty) ...[
                      SizedBox(height: Responsive.spacing(context, 4)),
                      Text(
                        task.description!,
                        style: TextStyle(
                          fontSize: Responsive.fontSize(context, 14),
                          color: AppColors.textSecondary,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: Responsive.spacing(context, 16)),
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: Responsive.spacing(context, 12),
                  vertical: Responsive.spacing(context, 6),
                ),
                decoration: BoxDecoration(
                  color: priorityColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(
                    Responsive.borderRadius(context, 12),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      CustomIcons.flag,
                      size: Responsive.iconSize(context, 14),
                      color: priorityColor,
                    ),
                    SizedBox(width: Responsive.spacing(context, 4)),
                    Text(
                      task.priority.toUpperCase(),
                      style: TextStyle(
                        fontSize: Responsive.fontSize(context, 12),
                        fontWeight: FontWeight.w600,
                        color: priorityColor,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              if (completionDate != null) ...[
                Icon(
                  CustomIcons.clock,
                  size: Responsive.iconSize(context, 14),
                  color: AppColors.textSecondary,
                ),
                SizedBox(width: Responsive.spacing(context, 4)),
                Text(
                  _formatDate(completionDate, context),
                  style: TextStyle(
                    fontSize: Responsive.fontSize(context, 12),
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

