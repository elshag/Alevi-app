import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import '../../../domain/entities/task.dart';
import '../../../domain/entities/task_status.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/responsive_text_styles.dart';
import '../../theme/app_colors.dart';
import '../custom_icons.dart';
import '../common/app_card.dart';

class TaskItem extends HookWidget {
  final Task task;
  final VoidCallback onTap;
  final VoidCallback? onStart;
  final int index;

  const TaskItem({
    super.key,
    required this.task,
    required this.onTap,
    this.onStart,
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

    useEffect(() {
      Future.delayed(Duration(milliseconds: index * 50), () {
        enterAnimationController.forward();
      });
      return null;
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
    final canStart = !task.completed &&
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
            child: AppCard(
              padding: EdgeInsets.all(Responsive.spacing(context, 16)),
              margin: EdgeInsets.only(bottom: Responsive.spacing(context, 12)),
              borderRadius: Responsive.borderRadius(context, 16),
              backgroundColor: statusInfo.backgroundColor,
              boxShadow: [
                BoxShadow(
                  color: statusInfo.shadowColor.withOpacity(0.08),
                  offset: const Offset(0, 2),
                  blurRadius: 8,
                  spreadRadius: 0,
                ),
              ],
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
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                task.title,
                                style: context
                                    .responsiveTextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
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
                            if (task.priority == "high" &&
                                !task.completed)
                              Container(
                                margin: EdgeInsets.only(
                                  left: Responsive.spacing(context, 8),
                                ),
                                width: Responsive.spacing(context, 6),
                                height: Responsive.spacing(context, 6),
                                decoration: const BoxDecoration(
                                  color: AppColors.priorityHigh,
                                  shape: BoxShape.circle,
                                ),
                              ),
                          ],
                        ),
                        if (task.status == TaskStatus.inProgress &&
                            task.startedAt != null)
                          Padding(
                            padding: EdgeInsets.only(
                              top: Responsive.spacing(context, 6),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  CustomIcons.timer,
                                  size: Responsive.iconSize(context, 14),
                                  color: AppColors.primary,
                                ),
                                SizedBox(
                                  width: Responsive.spacing(context, 4),
                                ),
                                Text(
                                  '${task.totalTimeMinutes} min',
                                  style: context.responsiveTextStyle(
                                    fontSize: 12,
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          )
                        else if (task.estimate != null &&
                            !task.completed)
                          Padding(
                            padding: EdgeInsets.only(
                              top: Responsive.spacing(context, 6),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  CustomIcons.clock,
                                  size: Responsive.iconSize(context, 14),
                                  color: AppColors.textSecondary,
                                ),
                                SizedBox(
                                  width: Responsive.spacing(context, 4),
                                ),
                                Text(
                                  '${task.estimate} min',
                                  style: context.responsiveTextStyle(
                                    fontSize: 12,
                                    color: AppColors.textSecondary,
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
                    )
                  else if (task.status == TaskStatus.planned)
                    Container(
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
                        CustomIcons.calendar,
                        color: AppColors.primary,
                        size: Responsive.iconSize(context, 16),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  _StatusInfo _getStatusInfo(Task task) {
    switch (task.status) {
      case TaskStatus.todo:
        return _StatusInfo(
          icon: CustomIcons.circle,
          iconColor: AppColors.textSecondary,
          iconBackgroundColor: AppColors.border,
          backgroundColor: AppColors.background,
          shadowColor: AppColors.primary,
        );
      case TaskStatus.planned:
        return _StatusInfo(
          icon: CustomIcons.calendar,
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
