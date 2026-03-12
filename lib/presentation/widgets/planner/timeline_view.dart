import 'dart:async';
import 'package:alevi/core/constants/app_routes.dart';
import 'package:alevi/core/injection/injection.dart';
import 'package:alevi/core/services/navigation_service.dart';
import 'package:alevi/domain/stores/auth_store.dart';
import 'package:alevi/presentation/widgets/auth/login_modal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import '../../../domain/entities/schedule_item.dart';
import '../../../domain/entities/task.dart';
import '../../../domain/entities/task_status.dart';
import '../../../domain/stores/task_store.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/utils/responsive_text_styles.dart';
import '../../../core/utils/localization_extension.dart';
import '../../theme/app_colors.dart';
import '../custom_icons.dart';
import 'task_completion_celebration.dart';

const double hourHeight = 70.0;
const int startHour = 6;
const int endHour = 23;

class TimelineView extends HookWidget {
  final List<SchedulePeriod> schedule;
  final TaskStore taskStore;
  final DateTime? selectedDate;
  final Function(Task, int)? onTaskSchedule;
  final ScrollController? scrollController;
  final ValueNotifier<bool>? isDraggingNotifier;

  final authStore = getIt<AuthStore>();
  final navigationService = getIt<NavigationService>();
  TimelineView({
    super.key,
    required this.schedule,
    required this.taskStore,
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
    final draggedTaskId = useState<String?>(null);
    final dragOffset = useState<double?>(null);
    final lastDragTop = useState<double?>(null);
    final initialDragY = useState<double?>(null);
    final draggedTask = useState<Task?>(null);
    final draggedTimelineTask = useState<TimelineTask?>(null);
    final hasMoved = useState<bool>(false);
    final timelineKey = useRef(GlobalKey());
    final scrollTimer = useRef<Timer?>(null);

    useEffect(() {
      animationController.forward();
      return () {
        scrollTimer.value?.cancel();
      };
    }, []);

    final timeSlots = _generateTimeSlots();
    final scheduledTasks = _getScheduledTasks(context);
    final now = DateTime.now();
    final selectedDate = this.selectedDate ?? now;
    final isToday = _isToday(selectedDate);
    final currentHour = isToday ? now.hour : null;
    final currentMinute = isToday ? now.minute : null;

    return FadeTransition(
      opacity: animationController,
      child: Listener(
        behavior: HitTestBehavior.translucent,
        onPointerMove: (event) {
          // Stop pointer events from reaching scroll view when dragging
          if (draggedTaskId.value != null) {
            // Consume the event to prevent scroll view from receiving it
          }
        },
        child: NotificationListener<ScrollNotification>(
          onNotification: (notification) {
            // Prevent scrolling when dragging a task
            if (draggedTaskId.value != null) {
              return true; // Consume the notification to prevent scrolling
            }
            return false;
          },
          child: Stack(
            key: timelineKey.value,
            children: [
              Column(
                children: timeSlots.map((slot) {
                  final isCurrentHour =
                      currentHour != null && slot.hour == currentHour;
                  return Container(
                    height: hourHeight,
                    decoration: BoxDecoration(
                      border: Border(
                        top: BorderSide(
                          color: isCurrentHour
                              ? AppColors.primary
                              : AppColors.border,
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
                              style: context.responsiveTextStyle(
                                fontSize: isCurrentHour ? 14 : 12,
                                fontWeight: isCurrentHour
                                    ? FontWeight.w700
                                    : FontWeight.w600,
                                color: isCurrentHour
                                    ? AppColors.primary
                                    : AppColors.textSecondary,
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(
                              right: Responsive.spacing(context, 16),
                            ),
                            child: Container(
                              height: double.infinity,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                  Responsive.borderRadius(context, 8),
                                ),
                                border: Border.all(
                                  color: AppColors.border,
                                  style: BorderStyle.solid,
                                  width: 1,
                                ),
                              ),
                              child: Center(
                                child: InkWell(
                                  onTap: () {
                                    if (authStore.isAuthenticated) {
                                      final dateOnly = DateTime(
                                        selectedDate.year,
                                        selectedDate.month,
                                        selectedDate.day,
                                      );
                                      navigationService.go(
                                        AppRoutes.addTask,
                                        extra: {
                                          'date': dateOnly,
                                          'hour': slot.hour,
                                        },
                                      );
                                    } else {
                                      showModalBottomSheet(
                                        context: context,
                                        isScrollControlled: true,
                                        backgroundColor: Colors.transparent,
                                        builder: (context) =>
                                            const LoginModal(),
                                      );
                                    }
                                  },
                                  child: Text(
                                    context.l10n.addTask,
                                    style: context.responsiveTextStyle(
                                      fontSize: 11,
                                      color: AppColors.textSecondary.withValues(
                                        alpha: 0.5,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
              ...scheduledTasks.asMap().entries.map((entry) {
                final index = entry.key;
                final timelineTask = entry.value;
                final baseTop = _calculateTaskTop(
                  timelineTask.startHour,
                  timelineTask.startMinute,
                );
                final top =
                    draggedTaskId.value == timelineTask.task.id &&
                        dragOffset.value != null
                    ? baseTop + dragOffset.value!
                    : baseTop;
                final height = _calculateTaskHeight(timelineTask.duration);
                final isCompleted =
                    timelineTask.task.status == TaskStatus.completed;
                final isDragging = draggedTaskId.value == timelineTask.task.id;
                final taskKey = GlobalKey();

                return AnimatedPositioned(
                  duration: isDragging
                      ? const Duration(milliseconds: 0)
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
                    builder: (context, value, child) {
                      return Transform.scale(
                        scale: isDragging ? 1.0 : (0.8 + (0.2 * value)),
                        child: Opacity(
                          opacity: isDragging
                              ? 0.3
                              : (value * (isCompleted ? 0.5 : 1.0)),
                          child: child,
                        ),
                      );
                    },
                    child: Container(
                      key: taskKey,
                      child: Listener(
                        behavior: HitTestBehavior.opaque,
                        onPointerDown: (event) {
                          if (!isCompleted && draggedTaskId.value == null) {
                            hasMoved.value = false;
                            HapticFeedback.mediumImpact();

                            // Notify that dragging is starting
                            if (isDraggingNotifier != null) {
                              isDraggingNotifier!.value = true;
                            }

                            final RenderBox? renderBox =
                                timelineKey.value.currentContext
                                        ?.findRenderObject()
                                    as RenderBox?;
                            if (renderBox != null) {
                              final localPosition = renderBox.globalToLocal(
                                event.position,
                              );
                              _handleDragStart(
                                timelineTask.task.id,
                                localPosition.dy,
                                timelineTask.task,
                                timelineTask,
                                draggedTaskId,
                                initialDragY,
                                draggedTask,
                                draggedTimelineTask,
                              );
                            } else {
                              _handleDragStart(
                                timelineTask.task.id,
                                baseTop,
                                timelineTask.task,
                                timelineTask,
                                draggedTaskId,
                                initialDragY,
                                draggedTask,
                                draggedTimelineTask,
                              );
                            }
                          }
                        },
                        onPointerMove: (event) {
                          if (draggedTaskId.value == timelineTask.task.id &&
                              !isCompleted &&
                              initialDragY.value != null) {
                            hasMoved.value = true;
                            // Stop any ongoing scroll
                            if (scrollController != null &&
                                scrollController!.hasClients) {
                              scrollController!.position.jumpTo(
                                scrollController!.position.pixels,
                              );
                            }

                            final RenderBox? renderBox =
                                timelineKey.value.currentContext
                                        ?.findRenderObject()
                                    as RenderBox?;
                            if (renderBox != null) {
                              final localPosition = renderBox.globalToLocal(
                                event.position,
                              );
                              final deltaY =
                                  localPosition.dy - initialDragY.value!;
                              final newTop = baseTop + deltaY;
                              final maxHeight =
                                  (endHour - startHour + 1) * hourHeight;
                              final clampedTop = newTop.clamp(0.0, maxHeight);
                              lastDragTop.value = clampedTop;
                              _handleDragUpdate(
                                clampedTop - baseTop,
                                dragOffset,
                              );

                              // Handle auto-scroll when dragging near edges or when task reaches top
                              // Get the scroll view's position (where header widgets end)
                              double? headerWidgetsBottomPosition;
                              final currentScrollController = scrollController;
                              if (currentScrollController != null &&
                                  currentScrollController.hasClients) {
                                // Find the Scrollable widget (SingleChildScrollView) in the widget tree
                                final scrollableState = Scrollable.maybeOf(
                                  context,
                                );
                                if (scrollableState != null) {
                                  final scrollableContext =
                                      scrollableState.context;
                                  final scrollableRenderBox =
                                      scrollableContext.findRenderObject()
                                          as RenderBox?;
                                  if (scrollableRenderBox != null) {
                                    // Get the scroll view's top position in screen coordinates
                                    // This is where the header widgets (PlannerHeader + DateRangeSelector) end
                                    headerWidgetsBottomPosition =
                                        scrollableRenderBox
                                            .localToGlobal(Offset.zero)
                                            .dy;
                                  }
                                }
                              }

                              _handleAutoScroll(
                                event.position.dy,
                                context,
                                scrollController,
                                scrollTimer.value,
                                scrollTimer,
                                clampedTop, // Pass the task's top position
                                baseTop, // Pass the original base top
                                headerWidgetsBottomPosition, // Pass header widgets bottom position (where board starts)
                              );
                            }
                          }
                        },
                        onPointerUp: (event) {
                          // Stop auto-scroll
                          scrollTimer.value?.cancel();
                          scrollTimer.value = null;

                          // Notify that dragging is ending
                          if (isDraggingNotifier != null) {
                            isDraggingNotifier!.value = false;
                          }

                          final wasDragging =
                              draggedTaskId.value == timelineTask.task.id &&
                              hasMoved.value;

                          if (wasDragging && !isCompleted) {
                            if (lastDragTop.value != null) {
                              _handleDragEnd(
                                timelineTask.task,
                                lastDragTop.value!,
                                draggedTaskId,
                                dragOffset,
                                lastDragTop,
                                initialDragY,
                                draggedTask,
                                draggedTimelineTask,
                                selectedDate,
                                taskStore,
                              );
                            } else {
                              // Fallback to current top position
                              _handleDragEnd(
                                timelineTask.task,
                                top,
                                draggedTaskId,
                                dragOffset,
                                lastDragTop,
                                initialDragY,
                                draggedTask,
                                draggedTimelineTask,
                                selectedDate,
                                taskStore,
                              );
                            }
                            hasMoved.value = false;
                          } else if (draggedTaskId.value ==
                              timelineTask.task.id) {
                            // Reset drag state if no movement occurred
                            draggedTaskId.value = null;
                            dragOffset.value = null;
                            lastDragTop.value = null;
                            initialDragY.value = null;
                            draggedTask.value = null;
                            draggedTimelineTask.value = null;
                            hasMoved.value = false;

                            // Handle tap
                            if (!isCompleted) {
                              final RenderBox? renderBox =
                                  taskKey.currentContext?.findRenderObject()
                                      as RenderBox?;
                              if (renderBox != null) {
                                final position = renderBox.localToGlobal(
                                  Offset.zero,
                                );
                                final size = renderBox.size;
                                final taskCenter = Offset(
                                  position.dx + size.width / 2,
                                  position.dy + size.height / 2,
                                );
                                _handleTaskTap(
                                  timelineTask.task,
                                  context,
                                  taskCenter,
                                  taskStore,
                                );
                              } else {
                                // Fallback position calculation
                                final taskPosition = Offset(
                                  80 +
                                      (MediaQuery.of(context).size.width -
                                              80 -
                                              16) /
                                          2,
                                  top + height / 2,
                                );
                                _handleTaskTap(
                                  timelineTask.task,
                                  context,
                                  taskPosition,
                                  taskStore,
                                );
                              }
                            }
                          }
                        },
                        onPointerCancel: (event) {
                          // Stop auto-scroll
                          scrollTimer.value?.cancel();
                          scrollTimer.value = null;

                          // Notify that dragging is ending
                          if (isDraggingNotifier != null) {
                            isDraggingNotifier!.value = false;
                          }

                          if (draggedTaskId.value == timelineTask.task.id &&
                              !isCompleted) {
                            // Reset drag state on cancel
                            draggedTaskId.value = null;
                            dragOffset.value = null;
                            lastDragTop.value = null;
                            initialDragY.value = null;
                            draggedTask.value = null;
                            draggedTimelineTask.value = null;
                            hasMoved.value = false;
                          }
                        },
                        child: Container(
                          padding: EdgeInsets.all(
                            Responsive.spacing(context, 12),
                          ),
                          decoration: BoxDecoration(
                            color: timelineTask.color,
                            borderRadius: BorderRadius.circular(
                              Responsive.borderRadius(context, 12),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: timelineTask.color.withValues(
                                  alpha: 0.3,
                                ),
                                offset: const Offset(0, 2),
                                blurRadius: 8,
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
                                      timelineTask.task.title,
                                      style: context.responsiveTextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.white,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    SizedBox(
                                      height: Responsive.spacing(context, 4),
                                    ),
                                    Row(
                                      children: [
                                        Icon(
                                          CustomIcons.clock,
                                          size: Responsive.iconSize(
                                            context,
                                            12,
                                          ),
                                          color: Colors.white.withValues(
                                            alpha: 0.9,
                                          ),
                                        ),
                                        SizedBox(
                                          width: Responsive.spacing(context, 4),
                                        ),
                                        Text(
                                          '${timelineTask.duration}m',
                                          style: context.responsiveTextStyle(
                                            fontSize: 12,
                                            color: Colors.white.withValues(
                                              alpha: 0.9,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              TweenAnimationBuilder<double>(
                                tween: Tween(begin: 0.0, end: 1.0),
                                duration: const Duration(milliseconds: 200),
                                builder: (context, value, child) {
                                  return Transform.scale(
                                    scale: value,
                                    child: child,
                                  );
                                },
                                child: Icon(
                                  isCompleted
                                      ? CustomIcons.checkCircle
                                      : CustomIcons.circle,
                                  size: Responsive.iconSize(context, 20),
                                  color: Colors.white.withValues(
                                    alpha: isCompleted ? 1.0 : 0.7,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }),
              if (currentHour != null &&
                  currentHour >= startHour &&
                  currentHour <= endHour)
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeInOut,
                  top: _calculateTaskTop(currentHour, currentMinute!),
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
                                  color: AppColors.priorityHigh.withValues(
                                    alpha: 0.5,
                                  ),
                                  blurRadius: 4,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              if (draggedTaskId.value != null &&
                  draggedTask.value != null &&
                  draggedTimelineTask.value != null &&
                  lastDragTop.value != null)
                Positioned(
                  left: 80,
                  right: 16,
                  top: lastDragTop.value!,
                  height: _calculateTaskHeight(
                    draggedTimelineTask.value!.duration,
                  ),
                  child: Material(
                    elevation: 8,
                    borderRadius: BorderRadius.circular(
                      Responsive.borderRadius(context, 12),
                    ),
                    child: IgnorePointer(
                      child: _FloatingTaskWidget(
                        task: draggedTask.value!,
                        timelineTask: draggedTimelineTask.value!,
                        top: lastDragTop.value!,
                        onTimeCalculated: _calculateTimeFromPosition,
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

  List<TimeSlot> _generateTimeSlots() {
    final slots = <TimeSlot>[];
    for (int hour = startHour; hour <= endHour; hour++) {
      final period = hour >= 12 ? 'PM' : 'AM';
      final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
      slots.add(
        TimeSlot(
          hour: hour,
          label: '$displayHour:00 $period',
          shortLabel: '$displayHour$period',
        ),
      );
    }
    return slots;
  }

  List<TimelineTask> _getScheduledTasks(BuildContext context) {
    final tasks = <TimelineTask>[];
    final selectedDate = this.selectedDate ?? DateTime.now();

    for (final period in schedule) {
      for (final scheduleTask in period.tasks) {
        final task = scheduleTask.task;
        if (task != null) {
          int taskHour;
          int taskMinute = 0;

          if (task.startTime != null &&
              _isSameDay(task.startTime!, selectedDate)) {
            taskHour = task.startTime!.hour;
            taskMinute = task.startTime!.minute;
          } else {
            taskHour = _getDefaultHourForBlock(period.plannedBlock);
            taskMinute = 0;
          }

          if (taskHour >= startHour && taskHour <= endHour) {
            final duration = task.estimate ?? 30;

            tasks.add(
              TimelineTask(
                task: task,
                scheduleTask: scheduleTask,
                startHour: taskHour,
                startMinute: taskMinute,
                duration: duration,
                color: _getColorForPeriod(period.color),
              ),
            );
          }
        }
      }
    }

    tasks.sort((a, b) {
      final aTime = a.startHour * 60 + a.startMinute;
      final bTime = b.startHour * 60 + b.startMinute;
      return aTime.compareTo(bTime);
    });

    return tasks;
  }

  int _getDefaultHourForBlock(PlannedBlock block) {
    switch (block) {
      case PlannedBlock.morning:
        return 9;
      case PlannedBlock.afternoon:
        return 14;
      case PlannedBlock.evening:
        return 19;
    }
  }

  bool _isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }

  bool _isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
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

  double _calculateTaskTop(int hour, int minute) {
    final slotIndex = hour - startHour;
    final baseTop = slotIndex * hourHeight;
    final minuteOffset = (minute / 60) * hourHeight;
    return baseTop + minuteOffset + 4;
  }

  double _calculateTaskHeight(int duration) {
    final height = (duration / 60) * hourHeight - 8;
    return height < 65 ? 65 : height;
  }
}

(int hour, int minute) _calculateTimeFromPosition(double top) {
  // Account for the 4px offset used in _calculateTaskTop
  final adjustedTop = (top - 4).clamp(
    0.0,
    (endHour - startHour + 1) * hourHeight,
  );
  final totalMinutes = (adjustedTop / hourHeight) * 60;
  final hour = startHour + (totalMinutes ~/ 60);
  final minute = (totalMinutes % 60).round();

  // Clamp to valid hours
  final clampedHour = hour.clamp(startHour, endHour);
  final clampedMinute = minute.clamp(0, 59);

  return (clampedHour, clampedMinute);
}

void _handleDragStart(
  String taskId,
  double initialY,
  Task task,
  TimelineTask timelineTask,
  ValueNotifier<String?> draggedTaskId,
  ValueNotifier<double?> initialDragY,
  ValueNotifier<Task?> draggedTask,
  ValueNotifier<TimelineTask?> draggedTimelineTask,
) {
  draggedTaskId.value = taskId;
  initialDragY.value = initialY;
  draggedTask.value = task;
  draggedTimelineTask.value = timelineTask;
}

void _handleDragUpdate(double offset, ValueNotifier<double?> dragOffset) {
  dragOffset.value = offset;
}

Future<void> _handleDragEnd(
  Task task,
  double finalTop,
  ValueNotifier<String?> draggedTaskId,
  ValueNotifier<double?> dragOffset,
  ValueNotifier<double?> lastDragTop,
  ValueNotifier<double?> initialDragY,
  ValueNotifier<Task?> draggedTask,
  ValueNotifier<TimelineTask?> draggedTimelineTask,
  DateTime? selectedDate,
  TaskStore taskStore,
) async {
  draggedTaskId.value = null;
  dragOffset.value = null;
  lastDragTop.value = null;
  initialDragY.value = null;
  draggedTask.value = null;
  draggedTimelineTask.value = null;

  final (newHour, newMinute) = _calculateTimeFromPosition(finalTop);
  final date = selectedDate ?? DateTime.now();

  // Calculate new start time
  final newStartTime = DateTime(
    date.year,
    date.month,
    date.day,
    newHour,
    newMinute,
  );

  // Calculate new end time based on task duration
  final duration = task.estimate ?? 30;
  final newEndTime = newStartTime.add(Duration(minutes: duration));

  // Determine planned block based on new hour
  PlannedBlock plannedBlock;
  if (newHour < 12) {
    plannedBlock = PlannedBlock.morning;
  } else if (newHour < 18) {
    plannedBlock = PlannedBlock.afternoon;
  } else {
    plannedBlock = PlannedBlock.evening;
  }

  // Update the task
  final updatedTask = task.copyWith(
    startTime: newStartTime,
    endTime: newEndTime,
    plannedBlock: plannedBlock,
    plannedForDate: date,
  );

  await taskStore.updateTask(updatedTask);
}

void _handleAutoScroll(
  double pointerY,
  BuildContext context,
  ScrollController? scrollController,
  Timer? currentTimer,
  dynamic scrollTimerRef, [
  double? taskTop,
  double? taskBaseTop,
  double? timelineTopPosition,
]) {
  if (scrollController == null || !scrollController.hasClients) {
    return;
  }

  final screenHeight = MediaQuery.of(context).size.height;
  final scrollThreshold = 100.0; // Distance from edge to trigger scroll
  final headerThreshold =
      50.0; // Threshold for detecting when pointer is at header widgets position
  final scrollSpeed = 10.0; // Pixels to scroll per frame

  // Calculate distance from top and bottom of screen
  final distanceFromTop = pointerY;
  final distanceFromBottom = screenHeight - pointerY;

  double? scrollDelta;

  // Check if pointer is at the header widgets position (PlannerHeader + DateRangeSelector)
  // This is the key check: when finger reaches the board top (where weekday widgets are)
  if (timelineTopPosition != null && scrollController.position.pixels > 0) {
    // timelineTopPosition is where the header widgets end (scroll view top)
    // Check if pointer is at or near that position
    final distanceFromHeaderBottom = pointerY - timelineTopPosition;

    // If pointer is in the header widgets area (above or at the scroll view top), scroll up
    // This means finger is in the header widgets area (PlannerHeader + DateRangeSelector)
    // We check if pointer is above the header bottom (negative distance) or very close to it
    if (distanceFromHeaderBottom <= headerThreshold) {
      // Calculate speed based on how close to the header bottom
      // Closer to header bottom = faster scroll
      final speed = distanceFromHeaderBottom <= 0
          ? 1.0 // Maximum speed when in header area
          : (headerThreshold - distanceFromHeaderBottom) / headerThreshold;
      scrollDelta =
          -scrollSpeed * speed * 1.5; // Faster scroll when at board top
    }
  }

  // Check if the dragged task itself is near the top of the timeline
  if (scrollDelta == null &&
      taskTop != null &&
      taskBaseTop != null &&
      scrollController.position.pixels > 0) {
    // taskTop is relative to the timeline widget
    // Check if task is being dragged upward and is near the top of the timeline
    final isDraggingUpward = taskTop < taskBaseTop;
    final distanceFromTimelineTop = taskTop;

    // If dragging upward and task is near top of timeline, scroll up
    if (isDraggingUpward && distanceFromTimelineTop < headerThreshold * 2) {
      final speed =
          (headerThreshold * 2 - distanceFromTimelineTop) /
          (headerThreshold * 2);
      scrollDelta = -scrollSpeed * speed * 1.5;
    }
  }

  if (scrollDelta == null &&
      distanceFromTop < scrollThreshold &&
      scrollController.position.pixels > 0) {
    final speed = (scrollThreshold - distanceFromTop) / scrollThreshold;
    scrollDelta = -scrollSpeed * speed;
  }

  // Check if pointer is near bottom edge (independent check)
  if (scrollDelta == null &&
      distanceFromBottom < scrollThreshold &&
      scrollController.position.pixels <
          scrollController.position.maxScrollExtent) {
    final speed = (scrollThreshold - distanceFromBottom) / scrollThreshold;
    scrollDelta = scrollSpeed * speed;
  }

  // Start or update scroll timer
  if (scrollDelta != null && scrollDelta != 0) {
    currentTimer?.cancel();
    scrollTimerRef.value = Timer.periodic(const Duration(milliseconds: 16), (
      timer,
    ) {
      if (!scrollController.hasClients) {
        timer.cancel();
        scrollTimerRef.value = null;
        return;
      }

      final newPosition = (scrollController.position.pixels + scrollDelta!)
          .clamp(0.0, scrollController.position.maxScrollExtent);

      if (newPosition != scrollController.position.pixels) {
        scrollController.jumpTo(newPosition);
      } else {
        timer.cancel();
        scrollTimerRef.value = null;
      }
    });
  } else {
    // Stop scrolling if not near edges
    currentTimer?.cancel();
    scrollTimerRef.value = null;
  }
}

void _handleTaskTap(
  Task task,
  BuildContext context,
  Offset taskPosition,
  TaskStore taskStore,
) {
  if (task.status == TaskStatus.completed) {
    return;
  }

  HapticFeedback.mediumImpact();

  // Show celebration animation at task position
  _showCelebration(context, task, taskPosition, taskStore);
}

void _showCelebration(
  BuildContext context,
  Task task,
  Offset taskPosition,
  TaskStore taskStore,
) {
  // Get the global position
  final RenderBox? renderBox = context.findRenderObject() as RenderBox?;
  Offset globalPosition;

  if (renderBox != null) {
    globalPosition = renderBox.localToGlobal(taskPosition);
  } else {
    // Fallback: use the provided position directly
    globalPosition = taskPosition;
  }

  // Show the celebration as an overlay
  showDialog(
    context: context,
    barrierColor: Colors.transparent,
    barrierDismissible: false,
    builder: (dialogContext) => TaskCompletionCelebration(
      taskTitle: task.title,
      position: globalPosition,
      onComplete: () {
        Navigator.of(dialogContext).pop();
        taskStore.completeTask(task.id);
      },
    ),
  );
}

class _FloatingTaskWidget extends StatelessWidget {
  final Task task;
  final TimelineTask timelineTask;
  final double top;
  final (int, int) Function(double) onTimeCalculated;

  const _FloatingTaskWidget({
    required this.task,
    required this.timelineTask,
    required this.top,
    required this.onTimeCalculated,
  });

  @override
  Widget build(BuildContext context) {
    final (hour, minute) = onTimeCalculated(top);
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    final timeString =
        '$displayHour:${minute.toString().padLeft(2, '0')} $period';

    return Transform.scale(
      scale: 1.05,
      child: Container(
        padding: EdgeInsets.all(Responsive.spacing(context, 12)),
        decoration: BoxDecoration(
          color: timelineTask.color,
          borderRadius: BorderRadius.circular(
            Responsive.borderRadius(context, 12),
          ),
          boxShadow: [
            BoxShadow(
              color: timelineTask.color.withValues(alpha: 0.5),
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
                    style: context.responsiveTextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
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
                        timeString,
                        style: context.responsiveTextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.white.withValues(alpha: 0.9),
                        ),
                      ),
                      SizedBox(width: Responsive.spacing(context, 4)),
                      Text(
                        '• ${timelineTask.duration}m',
                        style: context.responsiveTextStyle(
                          fontSize: 12,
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
    );
  }
}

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
