import 'dart:async';
import 'package:alevi/presentation/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import '../../../domain/entities/task.dart';
import '../../../domain/entities/task_status.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/localization_extension.dart';
import '../../theme/app_colors.dart';
import '../custom_icons.dart';

enum _DurationDisplayType { timer, estimate, none }

class TaskItem extends HookWidget {
  final Task task;
  final VoidCallback onTap;
  final VoidCallback? onStart;
  final VoidCallback? onComplete;
  final int index;

  const TaskItem({
    super.key,
    required this.task,
    required this.onTap,
    this.onStart,
    this.onComplete,
    this.index = 0,
  });

  @override
  Widget build(BuildContext context) {
    final enterAnimationController = useAnimationController(
      duration: const Duration(milliseconds: 300),
    );
    final pressAnimationController = useAnimationController(
      duration: const Duration(milliseconds: 150),
    );

    final scaleAnimation = useMemoized(
      () => Tween<double>(begin: 0.9, end: 1.0).animate(
        CurvedAnimation(
          parent: enterAnimationController,
          curve: Curves.easeOut,
        ),
      ),
      [enterAnimationController],
    );
    final fadeAnimation = useMemoized(
      () => Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: enterAnimationController,
          curve: Curves.easeOut,
        ),
      ),
      [enterAnimationController],
    );
    final pressScaleAnimation = useMemoized(
      () => Tween<double>(begin: 1.0, end: 0.97).animate(
        CurvedAnimation(
          parent: pressAnimationController,
          curve: Curves.easeInOut,
        ),
      ),
      [pressAnimationController],
    );

    final progress = useState<double>(0.0);
    final hasCompleted = useRef<bool>(false);
    final enterAnimationActive = useRef<bool>(true);
    final isInProgress =
        task.status == TaskStatus.inProgress &&
        task.startedAt != null &&
        task.totalTimeMinutes > 0;
    final priorityColor = _getPriorityColor(task.priority);

    useEffect(() {
      if (!isInProgress) {
        progress.value = 0.0;
        hasCompleted.value = false;
        return null;
      }

      hasCompleted.value = false;

      final now = DateTime.now();
      final elapsed = now.difference(task.startedAt!).inMinutes;
      final total = task.totalTimeMinutes;
      final calculatedProgress = (elapsed / total).clamp(0.0, 1.0);
      progress.value = calculatedProgress;

      if (calculatedProgress >= 1.0 &&
          onComplete != null &&
          !hasCompleted.value) {
        hasCompleted.value = true;

        onComplete!();
        return null;
      }

      hasCompleted.value = false;

      final timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (task.status != TaskStatus.inProgress || hasCompleted.value) {
          timer.cancel();
          return;
        }
        final now = DateTime.now();
        final elapsed = now.difference(task.startedAt!).inMinutes;
        final total = task.totalTimeMinutes;
        final calculatedProgress = (elapsed / total).clamp(0.0, 1.0);
        progress.value = calculatedProgress;

        if (calculatedProgress >= 1.0 &&
            onComplete != null &&
            !hasCompleted.value) {
          hasCompleted.value = true;
          timer.cancel();
          onComplete!();
        }
      });

      return () => timer.cancel();
    }, [isInProgress, task.id, task.status]);

    useEffect(() {
      enterAnimationActive.value = true;
      Timer? delayTimer;
      delayTimer = Timer(Duration(milliseconds: index * 50), () {
        if (enterAnimationActive.value) {
          try {
            enterAnimationController.forward();
          } catch (e) {}
        }
      });
      return () {
        enterAnimationActive.value = false;
        delayTimer?.cancel();
      };
    }, [index]);

    void handleTapDown(TapDownDetails details) {
      pressAnimationController.forward();
    }

    void handleTapUp(TapUpDetails details) {
      pressAnimationController.reverse();
      onTap();
    }

    void handleTapCancel() {
      pressAnimationController.reverse();
    }

    final statusInfo = _getStatusInfo(task);
    final canStart =
        !task.completed &&
        task.status != TaskStatus.inProgress &&
        task.startedAt == null;
    return FadeTransition(
      opacity: fadeAnimation,
      child: ScaleTransition(
        scale: scaleAnimation,
        child: GestureDetector(
          onTapDown: handleTapDown,
          onTapUp: handleTapUp,
          onTapCancel: handleTapCancel,
          child: ScaleTransition(
            scale: pressScaleAnimation,
            child: Container(
              margin: EdgeInsets.only(bottom: Responsive.spacing(context, 12)),
              decoration: BoxDecoration(
                color: priorityColor.withOpacity(0.12),
                borderRadius: BorderRadius.circular(
                  Responsive.borderRadius(context, 16),
                ),
                boxShadow: [
                  BoxShadow(
                    color: priorityColor.withOpacity(0.15),
                    offset: const Offset(0, 2),
                    blurRadius: 8,
                    spreadRadius: 0,
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(
                  Responsive.borderRadius(context, 16),
                ),
                child: Stack(
                  clipBehavior: Clip.hardEdge,
                  children: [
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              priorityColor.withOpacity(0.06),
                              priorityColor.withOpacity(0.02),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(Responsive.spacing(context, 16)),
                      child: Row(
                        children: [
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 300),
                            transitionBuilder: (child, animation) {
                              return ScaleTransition(
                                scale: animation,
                                child: child,
                              );
                            },
                            child: Container(
                              key: ValueKey(task.status),
                              width: Responsive.iconSize(context, 48),
                              height: Responsive.iconSize(context, 48),
                              decoration: BoxDecoration(
                                color: statusInfo.iconBackgroundColor,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                statusInfo.icon,
                                color: statusInfo.iconColor,
                                size: Responsive.iconSize(context, 24),
                              ),
                            ),
                          ),
                          SizedBox(width: Responsive.spacing(context, 12)),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  task.title,
                                  style: context.appTheme.body3
                                      .copyWith(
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
                                SizedBox(
                                  height: Responsive.spacing(context, 8),
                                ),
                                Wrap(
                                  spacing: Responsive.spacing(context, 8),
                                  runSpacing: Responsive.spacing(context, 6),
                                  children: [
                                    _StatusTag(
                                      status: task.status,
                                      context: context,
                                    ),
                                    _PriorityTag(
                                      priority: task.priority,
                                      context: context,
                                    ),
                                  ],
                                ),
                                _TaskDurationRow(task: task),
                              ],
                            ),
                          ),
                          _TaskTrailingAction(
                            task: task,
                            canStart: canStart,
                            onStart: onStart,
                          ),
                        ],
                      ),
                    ),
                    if (isInProgress)
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: AnimatedBuilder(
                          animation: progress,
                          builder: (context, child) {
                            return ClipRRect(
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(
                                  Responsive.borderRadius(context, 16),
                                ),
                                bottomRight: Radius.circular(
                                  Responsive.borderRadius(context, 16),
                                ),
                              ),
                              child: Stack(
                                children: [
                                  Container(
                                    height: 4,
                                    color: AppColors.primary.withOpacity(0.1),
                                  ),
                                  FractionallySizedBox(
                                    widthFactor: progress.value,
                                    child: Container(
                                      height: 4,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            AppColors.primary,
                                            AppColors.primary.withOpacity(0.85),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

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

  _StatusInfo _getStatusInfo(Task task) {
    switch (task.status) {
      case TaskStatus.todo:
        return _StatusInfo(
          icon: CustomIcons.calendar,
          iconColor: AppColors.textSecondary,
          iconBackgroundColor: AppColors.border,
          backgroundColor: AppColors.background,
          shadowColor: AppColors.primary,
        );
      case TaskStatus.planned:
        return _StatusInfo(
          icon: CustomIcons.eventNote,
          iconColor: AppColors.primary,
          iconBackgroundColor: AppColors.primary.withOpacity(0.1),
          backgroundColor: AppColors.background,
          shadowColor: AppColors.primary,
        );
      case TaskStatus.inProgress:
        return _StatusInfo(
          icon: CustomIcons.play,
          iconColor: Colors.white,
          iconBackgroundColor: AppColors.primary,
          backgroundColor: AppColors.lightBlue,
          shadowColor: AppColors.primary,
        );
      case TaskStatus.completed:
        return _StatusInfo(
          icon: CustomIcons.checkCircle,
          iconColor: AppColors.priorityLow,
          iconBackgroundColor: AppColors.priorityLow.withOpacity(0.1),
          backgroundColor: AppColors.background,
          shadowColor: AppColors.priorityLow,
        );
      case TaskStatus.partial:
        return _StatusInfo(
          icon: CustomIcons.pause,
          iconColor: AppColors.priorityMedium,
          iconBackgroundColor: AppColors.priorityMedium.withOpacity(0.1),
          backgroundColor: AppColors.background,
          shadowColor: AppColors.priorityMedium,
        );
    }
  }
}

class _TaskDurationRow extends StatelessWidget {
  const _TaskDurationRow({required this.task});

  final Task task;

  @override
  Widget build(BuildContext context) {
    final displayType =
        task.status == TaskStatus.inProgress && task.startedAt != null
        ? _DurationDisplayType.timer
        : (task.estimate != null && !task.completed)
        ? _DurationDisplayType.estimate
        : _DurationDisplayType.none;

    switch (displayType) {
      case _DurationDisplayType.timer:
        return Padding(
          padding: EdgeInsets.only(top: Responsive.spacing(context, 6)),
          child: Row(
            children: [
              Icon(
                CustomIcons.timer,
                size: Responsive.iconSize(context, 14),
                color: AppColors.primary,
              ),
              SizedBox(width: Responsive.spacing(context, 4)),
              Text(
                '${task.totalTimeMinutes} min',
                style: context.appTheme.body3.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        );
      case _DurationDisplayType.estimate:
        return Padding(
          padding: EdgeInsets.only(top: Responsive.spacing(context, 6)),
          child: Row(
            children: [
              Icon(
                CustomIcons.clock,
                size: Responsive.iconSize(context, 14),
                color: AppColors.textSecondary,
              ),
              SizedBox(width: Responsive.spacing(context, 4)),
              Text(
                '${task.estimate} min',
                style: context.appTheme.body3.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        );
      case _DurationDisplayType.none:
        return const SizedBox.shrink();
    }
  }
}

class _TaskTrailingAction extends StatelessWidget {
  const _TaskTrailingAction({
    required this.task,
    required this.canStart,
    required this.onStart,
  });

  final Task task;
  final bool canStart;
  final VoidCallback? onStart;

  @override
  Widget build(BuildContext context) {
    if (canStart && onStart != null) {
      return GestureDetector(
        onTap: onStart,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.all(Responsive.spacing(context, 10)),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(
              Responsive.borderRadius(context, 10),
            ),
          ),
          child: Icon(
            CustomIcons.play,
            color: AppColors.primary,
            size: Responsive.iconSize(context, 20),
          ),
        ),
      );
    }
    switch (task.status) {
      case TaskStatus.planned:
        return Container(
          padding: EdgeInsets.symmetric(
            horizontal: Responsive.spacing(context, 8),
            vertical: Responsive.spacing(context, 6),
          ),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(
              Responsive.borderRadius(context, 8),
            ),
          ),
          child: Icon(
            CustomIcons.eventNote,
            color: AppColors.primary,
            size: Responsive.iconSize(context, 16),
          ),
        );
      default:
        return const SizedBox.shrink();
    }
  }
}

class _StatusInfo {
  final IconData icon;
  final Color iconColor;
  final Color iconBackgroundColor;
  final Color backgroundColor;
  final Color shadowColor;

  _StatusInfo({
    required this.icon,
    required this.iconColor,
    required this.iconBackgroundColor,
    required this.backgroundColor,
    required this.shadowColor,
  });
}

class _StatusTag extends StatelessWidget {
  final TaskStatus status;
  final BuildContext context;

  const _StatusTag({required this.status, required this.context});

  @override
  Widget build(BuildContext context) {
    final statusInfo = _getStatusTagInfo(status, context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.spacing(context, 8),
        vertical: Responsive.spacing(context, 4),
      ),
      decoration: BoxDecoration(
        color: statusInfo.backgroundColor,
        borderRadius: BorderRadius.circular(
          Responsive.borderRadius(context, 6),
        ),
        border: Border.all(color: statusInfo.borderColor, width: 1),
      ),
      child: Text(
        statusInfo.text,
        style: context.appTheme.body3.copyWith(color: statusInfo.textColor),
      ),
    );
  }

  _TagInfo _getStatusTagInfo(TaskStatus status, BuildContext context) {
    switch (status) {
      case TaskStatus.todo:
        return _TagInfo(
          text: context.l10n.statusTodo,
          textColor: AppColors.textSecondary,
          backgroundColor: AppColors.border,
          borderColor: AppColors.border,
        );
      case TaskStatus.planned:
        return _TagInfo(
          text: context.l10n.statusPlanned,
          textColor: AppColors.primary,
          backgroundColor: AppColors.primary.withOpacity(0.1),
          borderColor: AppColors.primary.withOpacity(0.3),
        );
      case TaskStatus.inProgress:
        return _TagInfo(
          text: context.l10n.statusInProgress,
          textColor: AppColors.primary,
          backgroundColor: AppColors.lightBlue,
          borderColor: AppColors.primary.withOpacity(0.3),
        );
      case TaskStatus.completed:
        return _TagInfo(
          text: context.l10n.statusCompleted,
          textColor: AppColors.priorityLow,
          backgroundColor: AppColors.priorityLow.withOpacity(0.1),
          borderColor: AppColors.priorityLow.withOpacity(0.3),
        );
      case TaskStatus.partial:
        return _TagInfo(
          text: context.l10n.statusPartial,
          textColor: AppColors.priorityMedium,
          backgroundColor: AppColors.priorityMedium.withOpacity(0.1),
          borderColor: AppColors.priorityMedium.withOpacity(0.3),
        );
    }
  }
}

class _PriorityTag extends StatelessWidget {
  final String priority;
  final BuildContext context;

  const _PriorityTag({required this.priority, required this.context});

  @override
  Widget build(BuildContext context) {
    final priorityInfo = _getPriorityTagInfo(priority, context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.spacing(context, 8),
        vertical: Responsive.spacing(context, 4),
      ),
      decoration: BoxDecoration(
        color: priorityInfo.backgroundColor,
        borderRadius: BorderRadius.circular(
          Responsive.borderRadius(context, 6),
        ),
        border: Border.all(color: priorityInfo.borderColor, width: 1),
      ),
      child: Text(
        priorityInfo.text,
        style: context.appTheme.body3.copyWith(color: priorityInfo.textColor),
      ),
    );
  }

  _TagInfo _getPriorityTagInfo(String priority, BuildContext context) {
    switch (priority.toLowerCase()) {
      case 'high':
        return _TagInfo(
          text: context.l10n.priorityHigh,
          textColor: AppColors.priorityHigh,
          backgroundColor: AppColors.priorityHigh.withOpacity(0.1),
          borderColor: AppColors.priorityHigh.withOpacity(0.3),
        );
      case 'medium':
        return _TagInfo(
          text: context.l10n.priorityMedium,
          textColor: AppColors.priorityMedium,
          backgroundColor: AppColors.priorityMedium.withOpacity(0.1),
          borderColor: AppColors.priorityMedium.withOpacity(0.3),
        );
      case 'low':
        return _TagInfo(
          text: context.l10n.priorityLow,
          textColor: AppColors.priorityLow,
          backgroundColor: AppColors.priorityLow.withOpacity(0.1),
          borderColor: AppColors.priorityLow.withOpacity(0.3),
        );
      default:
        return _TagInfo(
          text: context.l10n.priorityMedium,
          textColor: AppColors.priorityMedium,
          backgroundColor: AppColors.priorityMedium.withOpacity(0.1),
          borderColor: AppColors.priorityMedium.withOpacity(0.3),
        );
    }
  }
}

class _TagInfo {
  final String text;
  final Color textColor;
  final Color backgroundColor;
  final Color borderColor;

  _TagInfo({
    required this.text,
    required this.textColor,
    required this.backgroundColor,
    required this.borderColor,
  });
}
