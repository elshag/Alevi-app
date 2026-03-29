import 'dart:async';
import 'package:alevi/core/injection/injection.dart';
import 'package:alevi/core/services/app_navigator.dart';
import 'package:alevi/domain/stores/timeline_store.dart';
import 'package:alevi/presentation/navigation/app_router.dart';
import 'package:alevi/domain/stores/auth_store.dart';
import 'package:alevi/presentation/theme/app_theme.dart';
import 'package:alevi/presentation/widgets/auth/login_modal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../../domain/entities/schedule_item.dart';
import '../../../domain/entities/task.dart';
import '../../../domain/entities/task_status.dart';
import '../../../domain/stores/task_store.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/tracked_bottom_sheet.dart';
import '../../../core/utils/localization_extension.dart';
import '../../theme/app_colors.dart';
import '../custom_icons.dart';
import 'task_completion_celebration.dart';

double get hourHeight => timelineHourHeight;

class TimelineView extends HookWidget {
  final List<SchedulePeriod> schedule;
  final DateTime? selectedDate;
  final Function(Task, int)? onTaskSchedule;
  final ScrollController? scrollController;
  final ValueNotifier<bool>? isDraggingNotifier;

  final TimelineStore _timelineStore = getIt<TimelineStore>();
  final TaskStore _taskStore = getIt<TaskStore>();
  final authStore = getIt<AuthStore>();
  final appNavigator = getIt<AppNavigator>();

  TimelineView({
    super.key,
    required this.schedule,
    this.selectedDate,
    this.onTaskSchedule,
    this.scrollController,
    this.isDraggingNotifier,
  });

  @override
  Widget build(BuildContext context) {
    final animationController = useAnimationController(
      duration: const Duration(milliseconds: 300),
    );
    final timelineKey = useRef(GlobalKey());
    final scrollTimer = useRef<Timer?>(null);

    useEffect(() {
      animationController.forward();
      return () => scrollTimer.value?.cancel();
    }, []);

    return Observer(
      builder: (_) {
        final startHour = _timelineStore.startHour;
        final endHour = _timelineStore.endHour;
        final timeSlots = _generateTimeSlots(startHour, endHour);
        final scheduledTasks = _getScheduledTasks(context, startHour, endHour);
        final now = DateTime.now();
        final date = selectedDate ?? now;
        final isToday = _isToday(date);
        final currentHour = isToday ? now.hour : null;
        final currentMinute = isToday ? now.minute : null;

        return FadeTransition(
          opacity: animationController,
          child: Listener(
            behavior: HitTestBehavior.translucent,
            child: NotificationListener<ScrollNotification>(
              onNotification: (n) => _timelineStore.draggedTaskId != null,
              child: Stack(
                key: timelineKey.value,
                children: [
                  KeyedSubtree(
                    key: const ValueKey('timeline_slots'),
                    child: Column(
                      children: timeSlots
                          .map(
                            (slot) => _TimeSlotRow(
                              slot: slot,
                              isCurrentHour:
                                  currentHour != null &&
                                  slot.hour == currentHour,
                              selectedDate: date,
                              onAddTask: _onSlotAddTask,
                            ),
                          )
                          .toList(),
                    ),
                  ),
                  ...scheduledTasks.asMap().entries.map((entry) {
                    final index = entry.key;
                    final timelineTask = entry.value;
                    return KeyedSubtree(
                      key: ValueKey('tile_${timelineTask.task.id}'),
                      child: _TimelineTaskTile(
                        index: index,
                        timelineTask: timelineTask,
                        selectedDate: date,
                        timelineKey: timelineKey.value,
                        scrollController: scrollController,
                        scrollTimer: scrollTimer,
                        isDraggingNotifier: isDraggingNotifier,
                        timelineStore: _timelineStore,
                        taskStore: _taskStore,
                        onTaskTap: _showCelebrationAndComplete,
                        startHour: startHour,
                        endHour: endHour,
                      ),
                    );
                  }),
                  if (currentHour != null &&
                      currentHour >= startHour &&
                      currentHour <= endHour)
                    KeyedSubtree(
                      key: const ValueKey('current_time_indicator'),
                      child: _CurrentTimeIndicator(
                        hour: currentHour,
                        minute: currentMinute!,
                      ),
                    ),
                  KeyedSubtree(
                    key: const ValueKey('floating_overlay'),
                    child: Observer(
                      builder: (_) {
                        if (!_timelineStore.isDragging ||
                            _timelineStore.draggedTask == null ||
                            _timelineStore.lastDragTop == null) {
                          return const SizedBox.shrink();
                        }
                        return _FloatingTaskOverlay(
                          task: _timelineStore.draggedTask!,
                          duration: _timelineStore.draggedDuration,
                          colorHex: _timelineStore.draggedColorHex,
                          top: _timelineStore.lastDragTop!,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _onSlotAddTask(BuildContext context, TimeSlot slot) {
    if (authStore.isAuthenticated) {
      final dateOnly = DateTime(
        (selectedDate ?? DateTime.now()).year,
        (selectedDate ?? DateTime.now()).month,
        (selectedDate ?? DateTime.now()).day,
      );
      appNavigator.push(
        AddTaskRoute(initialDate: dateOnly, initialHour: slot.hour),
      );
    } else {
      showTrackedModalBottomSheet(
        context: context,
        modalName: 'login_modal_sheet',
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (context) => const LoginModal(),
      );
    }
  }

  void _showCelebrationAndComplete(
    BuildContext context,
    Task task,
    Offset position,
  ) {
    if (task.status == TaskStatus.completed) return;
    HapticFeedback.mediumImpact();
    final renderBox = context.findRenderObject() as RenderBox?;
    final globalPosition = renderBox != null
        ? renderBox.localToGlobal(position)
        : position;
    showDialog(
      context: context,
      barrierColor: Colors.transparent,
      barrierDismissible: false,
      builder: (dialogContext) => TaskCompletionCelebration(
        taskTitle: task.title,
        position: globalPosition,
        onComplete: () {
          Navigator.of(dialogContext).pop();
          _taskStore.completeTask(task.id);
        },
      ),
    );
  }

  List<TimeSlot> _generateTimeSlots(int startHour, int endHour) {
    final slots = <TimeSlot>[];
    for (int h = startHour; h <= endHour; h++) {
      final period = h >= 12 ? 'PM' : 'AM';
      final displayHour = h > 12 ? h - 12 : (h == 0 ? 12 : h);
      slots.add(
        TimeSlot(
          hour: h,
          label: '$displayHour:00 $period',
          shortLabel: '$displayHour$period',
        ),
      );
    }
    return slots;
  }

  List<TimelineTask> _getScheduledTasks(
    BuildContext context,
    int startHour,
    int endHour,
  ) {
    final tasks = <TimelineTask>[];
    final date = selectedDate ?? DateTime.now();
    for (final period in schedule) {
      for (final scheduleTask in period.tasks) {
        final task = scheduleTask.task;
        if (task == null) continue;
        int taskHour;
        int taskMinute = 0;
        if (task.startTime != null && _isSameDay(task.startTime!, date)) {
          taskHour = task.startTime!.hour;
          taskMinute = task.startTime!.minute;
        } else {
          taskHour = _defaultHourForBlock(period.plannedBlock);
        }
        if (taskHour >= startHour && taskHour <= endHour) {
          tasks.add(
            TimelineTask(
              task: task,
              scheduleTask: scheduleTask,
              startHour: taskHour,
              startMinute: taskMinute,
              duration: task.estimate ?? 30,
              color: _colorForPeriod(period.color),
            ),
          );
        }
      }
    }
    tasks.sort(
      (a, b) => (a.startHour * 60 + a.startMinute).compareTo(
        b.startHour * 60 + b.startMinute,
      ),
    );
    return tasks;
  }

  bool _isToday(DateTime d) {
    final n = DateTime.now();
    return d.year == n.year && d.month == n.month && d.day == n.day;
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  Color _colorForPeriod(String hex) {
    switch (hex) {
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

  static int _defaultHourForBlock(PlannedBlock block) {
    switch (block) {
      case PlannedBlock.morning:
        return 9;
      case PlannedBlock.afternoon:
        return 14;
      case PlannedBlock.evening:
        return 19;
    }
  }
}

// --- Time slot row ---
class _TimeSlotRow extends StatelessWidget {
  final TimeSlot slot;
  final bool isCurrentHour;
  final DateTime selectedDate;
  final void Function(BuildContext, TimeSlot) onAddTask;

  const _TimeSlotRow({
    required this.slot,
    required this.isCurrentHour,
    required this.selectedDate,
    required this.onAddTask,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: hourHeight,
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: isCurrentHour ? AppColors.primary : AppColors.border,
            width: isCurrentHour ? 2 : 1,
          ),
        ),
        color: isCurrentHour
            ? AppColors.lightBlue.withValues(alpha: 0.3)
            : Colors.transparent,
      ),
      child: Row(
        children: [
          SizedBox(
            width: 70,
            child: Padding(
              padding: EdgeInsets.only(
                top: Responsive.spacing(context, 4),
                left: Responsive.spacing(context, 16),
              ),
              child: Text(
                slot.shortLabel,
                style: context.appTheme.body3.copyWith(
                  color: isCurrentHour
                      ? AppColors.primary
                      : AppColors.textSecondary,
                ),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(right: Responsive.spacing(context, 16)),
              child: Center(
                child: InkWell(
                  onTap: () => onAddTask(context, slot),
                  child: Text(
                    context.l10n.addTask,
                    style: context.appTheme.body3.copyWith(
                      color: AppColors.textSecondary.withValues(alpha: 0.5),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TimelineTaskTile extends HookWidget {
  final int index;
  final TimelineTask timelineTask;
  final DateTime selectedDate;
  final GlobalKey timelineKey;
  final ScrollController? scrollController;
  final ObjectRef<Timer?> scrollTimer;
  final ValueNotifier<bool>? isDraggingNotifier;
  final TimelineStore timelineStore;
  final TaskStore taskStore;
  final void Function(BuildContext, Task, Offset) onTaskTap;
  final int startHour;
  final int endHour;

  const _TimelineTaskTile({
    required this.index,
    required this.timelineTask,
    required this.selectedDate,
    required this.timelineKey,
    required this.scrollController,
    required this.scrollTimer,
    required this.isDraggingNotifier,
    required this.timelineStore,
    required this.taskStore,
    required this.onTaskTap,
    required this.startHour,
    required this.endHour,
  });

  @override
  Widget build(BuildContext context) {
    final cardKey = useMemoized(() => GlobalKey());

    final baseTop = timelineStore.taskTopFromTime(
      timelineTask.startHour,
      timelineTask.startMinute,
    );
    final height = timelineStore.taskHeightFromDuration(timelineTask.duration);
    final isCompleted = timelineTask.task.status == TaskStatus.completed;

    return Observer(
      builder: (_) {
        final top =
            timelineStore.draggedTaskId == timelineTask.task.id &&
                timelineStore.dragOffset != null
            ? baseTop + timelineStore.dragOffset!
            : baseTop;
        final isDragging = timelineStore.draggedTaskId == timelineTask.task.id;

        return AnimatedPositioned(
          duration: isDragging
              ? Duration.zero
              : Duration(milliseconds: 300 + (index * 50)),
          curve: Curves.easeOutCubic,
          top: top,
          left: 80,
          right: 16,
          height: height,
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: Duration(milliseconds: 300 + (index * 50)),
            curve: Curves.easeOutCubic,
            builder: (context, value, child) => Transform.scale(
              scale: isDragging ? 1.0 : (0.8 + (0.2 * value)),
              child: Opacity(
                opacity: isDragging ? 0.3 : (value * (isCompleted ? 0.5 : 1.0)),
                child: child,
              ),
            ),
            child: Listener(
              behavior: HitTestBehavior.opaque,
              onPointerDown: (e) => _onPointerDown(e, baseTop, isCompleted),
              onPointerMove: (e) =>
                  _onPointerMove(context, e, baseTop, isCompleted),
              onPointerUp: (e) => _onPointerUp(
                context,
                e,
                baseTop,
                top,
                height,
                isCompleted,
                cardKey,
              ),
              onPointerCancel: (_) => _onPointerCancel(),
              child: _TaskCardContent(key: cardKey, timelineTask: timelineTask),
            ),
          ),
        );
      },
    );
  }

  void _onPointerDown(PointerDownEvent e, double baseTop, bool isCompleted) {
    if (isCompleted || timelineStore.draggedTaskId != null) return;
    HapticFeedback.mediumImpact();
    isDraggingNotifier?.value = true;
    timelineStore.startDrag(
      taskId: timelineTask.task.id,
      initialY: _localY(e.position) ?? baseTop,
      task: timelineTask.task,
      duration: timelineTask.duration,
      colorHex: _colorToHex(timelineTask.color),
    );
  }

  void _onPointerMove(
    BuildContext context,
    PointerMoveEvent e,
    double baseTop,
    bool isCompleted,
  ) {
    if (timelineStore.draggedTaskId != timelineTask.task.id ||
        isCompleted ||
        timelineStore.initialDragY == null)
      return;

    if (scrollController?.hasClients == true) {
      scrollController!.position.jumpTo(scrollController!.position.pixels);
    }
    final localY = _localY(e.position);
    if (localY == null) return;
    final deltaY = localY - timelineStore.initialDragY!;
    final newTop = baseTop + deltaY;
    final maxH = (endHour - startHour + 1) * hourHeight;
    final clampedTop = newTop.clamp(0.0, maxH);
    timelineStore.updateLastDragTop(clampedTop);
    timelineStore.updateDrag(clampedTop - baseTop);

    final ctx = timelineKey.currentContext;
    if (ctx != null) {
      _runAutoScroll(ctx, e.position.dy, clampedTop, baseTop);
    }
  }

  void _onPointerUp(
    BuildContext context,
    PointerUpEvent e,
    double baseTop,
    double top,
    double height,
    bool isCompleted,
    GlobalKey cardKey,
  ) {
    scrollTimer.value?.cancel();
    scrollTimer.value = null;
    isDraggingNotifier?.value = false;

    final wasDragging =
        timelineStore.draggedTaskId == timelineTask.task.id &&
        timelineStore.hasMoved;

    if (wasDragging && !isCompleted) {
      timelineStore.endDrag(
        finalTop: timelineStore.lastDragTop ?? top,
        selectedDate: selectedDate,
      );
    } else if (timelineStore.draggedTaskId == timelineTask.task.id) {
      timelineStore.cancelDrag();
      if (!isCompleted) {
        final renderBox =
            cardKey.currentContext?.findRenderObject() as RenderBox?;
        final globalCenter = renderBox != null
            ? renderBox.localToGlobal(
                Offset(renderBox.size.width / 2, renderBox.size.height / 2),
              )
            : Offset(
                80 + (MediaQuery.of(context).size.width - 80 - 16) / 2,
                top + height / 2,
              );
        onTaskTap(context, timelineTask.task, globalCenter);
      }
    }
  }

  void _onPointerCancel() {
    scrollTimer.value?.cancel();
    scrollTimer.value = null;
    isDraggingNotifier?.value = false;
    if (timelineStore.draggedTaskId == timelineTask.task.id) {
      timelineStore.cancelDrag();
    }
  }

  double? _localY(Offset global) {
    final box = timelineKey.currentContext?.findRenderObject() as RenderBox?;
    return box?.globalToLocal(global).dy;
  }

  void _runAutoScroll(
    BuildContext context,
    double pointerY,
    double taskTop,
    double taskBaseTop,
  ) {
    final controller = scrollController;
    if (controller == null || !controller.hasClients) return;
    const scrollThreshold = 100.0;
    const headerThreshold = 50.0;
    const scrollSpeed = 10.0;
    final screenHeight = MediaQuery.of(context).size.height;
    double? scrollDelta;

    double? headerBottom;
    final scrollable = Scrollable.maybeOf(context);
    if (scrollable != null && controller.position.pixels > 0) {
      final box = scrollable.context.findRenderObject() as RenderBox?;
      headerBottom = box?.localToGlobal(Offset.zero).dy;
    }
    if (headerBottom != null && pointerY - headerBottom <= headerThreshold) {
      final dist = pointerY - headerBottom;
      final speed = dist <= 0
          ? 1.0
          : (headerThreshold - dist) / headerThreshold;
      scrollDelta = -scrollSpeed * speed * 1.5;
    }
    if (scrollDelta == null &&
        taskTop < taskBaseTop &&
        taskTop < headerThreshold * 2 &&
        controller.position.pixels > 0) {
      final speed = (headerThreshold * 2 - taskTop) / (headerThreshold * 2);
      scrollDelta = -scrollSpeed * speed * 1.5;
    }
    if (scrollDelta == null &&
        pointerY < scrollThreshold &&
        controller.position.pixels > 0) {
      scrollDelta =
          -scrollSpeed * (scrollThreshold - pointerY) / scrollThreshold;
    }
    if (scrollDelta == null &&
        screenHeight - pointerY < scrollThreshold &&
        controller.position.pixels < controller.position.maxScrollExtent) {
      scrollDelta =
          scrollSpeed *
          (scrollThreshold - (screenHeight - pointerY)) /
          scrollThreshold;
    }

    if (scrollDelta != null && scrollDelta != 0) {
      scrollTimer.value?.cancel();
      scrollTimer.value = Timer.periodic(const Duration(milliseconds: 16), (t) {
        if (!controller.hasClients) {
          t.cancel();
          scrollTimer.value = null;
          return;
        }
        final newPos = (controller.position.pixels + scrollDelta!).clamp(
          0.0,
          controller.position.maxScrollExtent,
        );
        if (newPos != controller.position.pixels) {
          controller.jumpTo(newPos);
        } else {
          t.cancel();
          scrollTimer.value = null;
        }
      });
    } else {
      scrollTimer.value?.cancel();
      scrollTimer.value = null;
    }
  }

  static String _colorToHex(Color c) {
    if (c == AppColors.morningColor) return "#FCD34D";
    if (c == AppColors.afternoonColor) return "#FB923C";
    if (c == AppColors.eveningColor) return "#818CF8";
    return "#FCD34D";
  }
}

class _TaskCardContent extends StatelessWidget {
  final TimelineTask timelineTask;

  const _TaskCardContent({super.key, required this.timelineTask});

  @override
  Widget build(BuildContext context) {
    final isCompleted = timelineTask.task.status == TaskStatus.completed;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.spacing(context, 12),
        vertical: Responsive.spacing(context, 6),
      ),
      decoration: BoxDecoration(
        color: timelineTask.color,
        borderRadius: BorderRadius.circular(
          Responsive.borderRadius(context, 12),
        ),
        boxShadow: [
          BoxShadow(
            color: timelineTask.color.withValues(alpha: 0.3),
            offset: const Offset(0, 2),
            blurRadius: 8,
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  timelineTask.task.title,
                  style: context.appTheme.body3.copyWith(color: Colors.white),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: Responsive.spacing(context, 4)),
                Row(
                  children: [
                    Icon(
                      CustomIcons.clock,
                      size: Responsive.iconSize(context, 12),
                      color: Colors.white.withValues(alpha: 0.9),
                    ),
                    SizedBox(width: Responsive.spacing(context, 4)),
                    Text(
                      '${timelineTask.duration}m',
                      style: context.appTheme.body3.copyWith(
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Icon(
            isCompleted ? CustomIcons.checkCircle : CustomIcons.circle,
            size: Responsive.iconSize(context, 20),
            color: Colors.white.withValues(alpha: isCompleted ? 1.0 : 0.7),
          ),
        ],
      ),
    );
  }
}

// --- Current time line ---
class _CurrentTimeIndicator extends StatelessWidget {
  final int hour;
  final int minute;

  const _CurrentTimeIndicator({required this.hour, required this.minute});

  @override
  Widget build(BuildContext context) {
    final store = getIt<TimelineStore>();
    final top = store.taskTopFromTime(hour, minute);
    return AnimatedPositioned(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
      top: top,
      left: 70,
      right: 16,
      child: Container(
        height: 2,
        decoration: BoxDecoration(
          color: AppColors.priorityHigh,
          boxShadow: [
            BoxShadow(
              color: AppColors.priorityHigh.withValues(alpha: 0.5),
              blurRadius: 4,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Stack(
          children: [
            Positioned(
              left: -6,
              top: -5,
              child: Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: AppColors.priorityHigh,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.priorityHigh.withValues(alpha: 0.5),
                      blurRadius: 4,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- Floating task overlay (while dragging) ---
class _FloatingTaskOverlay extends StatelessWidget {
  final Task task;
  final int duration;
  final String colorHex;
  final double top;

  const _FloatingTaskOverlay({
    required this.task,
    required this.duration,
    required this.colorHex,
    required this.top,
  });

  @override
  Widget build(BuildContext context) {
    final store = getIt<TimelineStore>();
    final (hour, minute) = store.timeFromPosition(top);
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    final timeStr = '$displayHour:${minute.toString().padLeft(2, '0')} $period';
    final color = _colorFromHex(colorHex);
    final height = store.taskHeightFromDuration(duration);

    return Positioned(
      left: 80,
      right: 16,
      top: top,
      height: height,
      child: Material(
        elevation: 8,
        borderRadius: BorderRadius.circular(
          Responsive.borderRadius(context, 12),
        ),
        child: IgnorePointer(
          child: Transform.scale(
            scale: 1.05,
            child: Container(
              padding: EdgeInsets.all(Responsive.spacing(context, 12)),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(
                  Responsive.borderRadius(context, 12),
                ),
                boxShadow: [
                  BoxShadow(
                    color: color.withValues(alpha: 0.5),
                    offset: const Offset(0, 8),
                    blurRadius: 20,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          task.title,
                          style: context.appTheme.body3.copyWith(
                            color: Colors.white,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: Responsive.spacing(context, 4)),
                        Row(
                          children: [
                            Icon(
                              CustomIcons.clock,
                              size: Responsive.iconSize(context, 12),
                              color: Colors.white.withValues(alpha: 0.9),
                            ),
                            SizedBox(width: Responsive.spacing(context, 4)),
                            Text(
                              timeStr,
                              style: context.appTheme.body3.copyWith(
                                color: Colors.white.withValues(alpha: 0.9),
                              ),
                            ),
                            SizedBox(width: Responsive.spacing(context, 4)),
                            Text(
                              '• ${duration}m',
                              style: context.appTheme.body3.copyWith(
                                color: Colors.white.withValues(alpha: 0.9),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.drag_handle,
                    color: Colors.white.withValues(alpha: 0.9),
                    size: Responsive.iconSize(context, 20),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  static Color _colorFromHex(String hex) {
    switch (hex) {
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

// --- Data classes (kept in file) ---
class TimeSlot {
  final int hour;
  final String label;
  final String shortLabel;
  TimeSlot({required this.hour, required this.label, required this.shortLabel});
}

class TimelineTask {
  final Task task;
  final ScheduleTask scheduleTask;
  final int startHour;
  final int startMinute;
  final int duration;
  final Color color;
  TimelineTask({
    required this.task,
    required this.scheduleTask,
    required this.startHour,
    required this.startMinute,
    required this.duration,
    required this.color,
  });
}
