import 'package:alevi/presentation/theme/app_theme.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../domain/stores/task_store.dart';
import '../../domain/entities/task.dart';
import '../../core/injection/injection.dart';
import '../../core/services/app_navigator.dart';
import '../../core/utils/responsive.dart';
import '../../core/utils/localization_extension.dart';
import '../theme/app_colors.dart';
import '../widgets/custom_icons.dart';
import 'package:intl/intl.dart';

@RoutePage()
class TasksStoryPage extends StatelessWidget {
  const TasksStoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final taskStore = getIt<TaskStore>();
    final appNavigator = getIt<AppNavigator>();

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
          onPressed: () => appNavigator.pop(),
        ),
        title: Text(context.l10n.tasksStory, style: context.appTheme.title2),
        centerTitle: true,
      ),
      body: Observer(
        builder: (_) {
          final allTasks = taskStore.tasks.toList()
            ..sort((a, b) {
              final aDate = a.updatedAt ?? a.createdAt ?? DateTime(1970);
              final bDate = b.updatedAt ?? b.createdAt ?? DateTime(1970);
              return bDate.compareTo(aDate);
            });

          if (allTasks.isEmpty) {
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
                    style: context.appTheme.title2,
                  ),
                  SizedBox(height: Responsive.spacing(context, 8)),
                  Text(
                    context.l10n.completeSomeTasks,
                    style: context.appTheme.body3,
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
            itemCount: allTasks.length,
            itemBuilder: (context, index) {
              final task = allTasks[index];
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
        border: Border.all(color: AppColors.border, width: 1),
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
                  task.completed ? CustomIcons.checkCircle : CustomIcons.circle,
                  color: priorityColor,
                  size: Responsive.iconSize(context, 20),
                ),
              ),
              SizedBox(width: Responsive.spacing(context, 12)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(task.title, style: context.appTheme.title3),
                    if (task.description != null &&
                        task.description!.isNotEmpty) ...[
                      SizedBox(height: Responsive.spacing(context, 4)),
                      Text(
                        task.description!,
                        style: context.appTheme.body3,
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
                      style: context.appTheme.body3,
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
                  style: context.appTheme.body3,
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
