import 'package:alevi/presentation/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import '../../../domain/entities/task.dart';
import '../../../domain/stores/task_store.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/localization_extension.dart';
import '../../theme/app_colors.dart';
import '../custom_icons.dart';
import '../common/app_card.dart';

class UnscheduledTasksCard extends HookWidget {
  final List<Task> tasks;
  final TaskStore taskStore;
  final Function(Task, int)? onQuickSchedule;

  const UnscheduledTasksCard({
    super.key,
    required this.tasks,
    required this.taskStore,
    this.onQuickSchedule,
  });

  Color _getPriorityColor(String priority) {
    switch (priority.toLowerCase()) {
      case 'high':
        return AppColors.priorityHigh;
      case 'medium':
        return AppColors.priorityMedium;
      case 'low':
        return AppColors.priorityLow;
      default:
        return AppColors.textSecondary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isExpanded = useState(false);
    final schedulingTaskIds = useState<Set<String>>(<String>{});
    final expandController = useAnimationController(
      duration: const Duration(milliseconds: 300),
    );
    final expandAnimation = useMemoized(
      () => CurvedAnimation(parent: expandController, curve: Curves.easeInOut),
      [expandController],
    );

    void toggleExpand() {
      HapticFeedback.lightImpact();
      isExpanded.value = !isExpanded.value;
      if (isExpanded.value) {
        expandController.forward();
      } else {
        expandController.reverse();
      }
    }

    Future<void> handleSchedule(Task task, int hour) async {
      HapticFeedback.mediumImpact();
      if (onQuickSchedule != null) {
        if (schedulingTaskIds.value.contains(task.id)) return;
        schedulingTaskIds.value = {...schedulingTaskIds.value, task.id};
        try {
          await onQuickSchedule!(task, hour);
        } finally {
          final next = {...schedulingTaskIds.value}..remove(task.id);
          schedulingTaskIds.value = next;
        }
      }
    }

    if (tasks.isEmpty) {
      return const SizedBox.shrink();
    }

    return Positioned(
      bottom: 16,
      left: 16,
      right: 16,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0.0, end: 1.0),
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
        builder: (context, value, child) {
          return Transform.translate(
            offset: Offset(0, 20 * (1 - value)),
            child: Opacity(opacity: value, child: child),
          );
        },
        child: AppCard(
          borderRadius: Responsive.borderRadius(context, 16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.15),
              offset: const Offset(0, 4),
              blurRadius: 12,
            ),
          ],
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              GestureDetector(
                onTap: toggleExpand,
                child: Container(
                  padding: EdgeInsets.all(Responsive.spacing(context, 16)),
                  decoration: BoxDecoration(
                    border: isExpanded.value
                        ? Border(
                            bottom: BorderSide(
                              color: AppColors.border,
                              width: 1,
                            ),
                          )
                        : null,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: Responsive.iconSize(context, 32),
                        height: Responsive.iconSize(context, 32),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFEF3C7),
                          borderRadius: BorderRadius.circular(
                            Responsive.iconSize(context, 16),
                          ),
                        ),
                        child: Center(
                          child: Text(
                            '${tasks.length}',
                            style: context.appTheme.body3.copyWith(
                              color: AppColors.priorityMedium,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: Responsive.spacing(context, 10)),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              context.l10n.unscheduledTasks,
                              style: context.appTheme.body3.copyWith(
                                color: AppColors.textPrimary,
                              ),
                            ),
                            Text(
                              context.l10n.tapToExpand,
                              style: context.appTheme.body3.copyWith(
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      AnimatedRotation(
                        turns: isExpanded.value ? 0.5 : 0.0,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                        child: Icon(
                          Icons.keyboard_arrow_down,
                          size: Responsive.iconSize(context, 18),
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizeTransition(
                sizeFactor: expandAnimation,
                child: Container(
                  constraints: BoxConstraints(
                    maxHeight: MediaQuery.of(context).size.height * 0.4,
                  ),
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(Responsive.spacing(context, 16)),
                    child: Column(
                      children: [
                        ...tasks.asMap().entries.map((entry) {
                          final index = entry.key;
                          final task = entry.value;
                          final priorityColor = _getPriorityColor(
                            task.priority,
                          );
                          return TweenAnimationBuilder<double>(
                            tween: Tween(begin: 0.0, end: 1.0),
                            duration: Duration(
                              milliseconds: 200 + (index * 50),
                            ),
                            curve: Curves.easeOutCubic,
                            builder: (context, value, child) {
                              return Transform.translate(
                                offset: Offset(20 * (1 - value), 0),
                                child: Opacity(opacity: value, child: child),
                              );
                            },
                            child: Container(
                              margin: EdgeInsets.only(
                                bottom: Responsive.spacing(context, 10),
                              ),
                              padding: EdgeInsets.all(
                                Responsive.spacing(context, 14),
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.background,
                                borderRadius: BorderRadius.circular(
                                  Responsive.borderRadius(context, 12),
                                ),
                                border: Border(
                                  left: BorderSide(
                                    color: priorityColor,
                                    width: 4,
                                  ),
                                ),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          task.title,
                                          style: context.appTheme.body3
                                              .copyWith(
                                                color: AppColors.textPrimary,
                                              ),
                                        ),
                                        SizedBox(
                                          height: Responsive.spacing(
                                            context,
                                            4,
                                          ),
                                        ),
                                        Row(
                                          children: [
                                            Icon(
                                              CustomIcons.clock,
                                              size: Responsive.iconSize(
                                                context,
                                                12,
                                              ),
                                              color: AppColors.textSecondary,
                                            ),
                                            SizedBox(
                                              width: Responsive.spacing(
                                                context,
                                                4,
                                              ),
                                            ),
                                            Text(
                                              task.estimate != null
                                                  ? '${task.estimate}m'
                                                  : context.l10n.noEstimate,
                                              style: context.appTheme.body3
                                                  .copyWith(
                                                    color:
                                                        AppColors.textSecondary,
                                                  ),
                                            ),
                                            if (task.priority != 'medium') ...[
                                              Text(
                                                ' • ',
                                                style: context.appTheme.body3
                                                    .copyWith(
                                                      color: AppColors.border,
                                                    ),
                                              ),
                                              Text(
                                                task.priority.toUpperCase(),
                                                style: context.appTheme.body3
                                                    .copyWith(
                                                      color: priorityColor,
                                                    ),
                                              ),
                                            ],
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: schedulingTaskIds.value
                                            .contains(task.id)
                                        ? null
                                        : () async {
                                            final nextHour =
                                                (DateTime.now().hour + 1)
                                                    .clamp(6, 23);
                                            await handleSchedule(task, nextHour);
                                          },
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: Responsive.spacing(
                                          context,
                                          12,
                                        ),
                                        vertical: Responsive.spacing(
                                          context,
                                          6,
                                        ),
                                      ),
                                      decoration: BoxDecoration(
                                        color: priorityColor,
                                        borderRadius: BorderRadius.circular(
                                          Responsive.borderRadius(context, 6),
                                        ),
                                      ),
                                      child: schedulingTaskIds.value
                                              .contains(task.id)
                                          ? SizedBox(
                                              width: Responsive.iconSize(
                                                context,
                                                14,
                                              ),
                                              height: Responsive.iconSize(
                                                context,
                                                14,
                                              ),
                                              child:
                                                  const CircularProgressIndicator(
                                                strokeWidth: 2,
                                                valueColor:
                                                    AlwaysStoppedAnimation(
                                                  Colors.white,
                                                ),
                                              ),
                                            )
                                          : Text(
                                              context.l10n.schedule,
                                              style: context.appTheme.body3
                                                  .copyWith(
                                                color: Colors.white,
                                              ),
                                            ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
