import 'package:injectable/injectable.dart';
import 'package:mobx/mobx.dart';

import '../entities/task.dart';
import '../entities/task_status.dart';
import 'day_range_store.dart';
import 'task_store.dart';

part 'timeline_store.g.dart';

const double timelineHourHeight = 70.0;

@singleton
class TimelineStore = _TimelineStore with _$TimelineStore;

abstract class _TimelineStore with Store {
  _TimelineStore(this._taskStore, this._dayRangeStore);

  final TaskStore _taskStore;
  final DayRangeStore _dayRangeStore;

  @computed
  int get startHour {
    final h = _dayRangeStore.startTime.hour;
    final e = _dayRangeStore.endTime.hour;
    return h <= e ? h : e;
  }

  @computed
  int get endHour {
    final h = _dayRangeStore.startTime.hour;
    final e = _dayRangeStore.endTime.hour;
    return h <= e ? e : h;
  }

  @observable
  String? draggedTaskId;

  @observable
  double? dragOffset;

  @observable
  double? lastDragTop;

  @observable
  double? initialDragY;

  @observable
  Task? draggedTask;

  @observable
  int draggedDuration = 30;

  @observable
  String draggedColorHex = '#FCD34D';

  @observable
  bool hasMoved = false;

  @computed
  bool get isDragging => draggedTaskId != null;

  // --- Actions ---
  @action
  void startDrag({
    required String taskId,
    required double initialY,
    required Task task,
    required int duration,
    required String colorHex,
  }) {
    draggedTaskId = taskId;
    initialDragY = initialY;
    draggedTask = task;
    draggedDuration = duration;
    draggedColorHex = colorHex;
    hasMoved = false;
  }

  @action
  void updateDrag(double offset) {
    dragOffset = offset;
    hasMoved = true;
  }

  @action
  void updateLastDragTop(double top) {
    lastDragTop = top;
  }

  @action
  Future<void> endDrag({
    required double finalTop,
    required DateTime? selectedDate,
  }) async {
    final task = draggedTask;

    final taskId = draggedTaskId;
    if (task == null || taskId == null) return;

    try {
      final (newHour, newMinute) = timeFromPosition(finalTop);
      final date = selectedDate ?? DateTime.now();
      final newStartTime = DateTime(
        date.year,
        date.month,
        date.day,
        newHour,
        newMinute,
      );
      final duration = task.estimate ?? 30;
      final newEndTime = newStartTime.add(Duration(minutes: duration));
      final plannedBlock = _plannedBlockForHour(newHour);

      final updatedTask = task.copyWith(
        startTime: newStartTime,
        endTime: newEndTime,
        plannedBlock: plannedBlock,
        plannedForDate: date,
        status: task.status == TaskStatus.completed
            ? TaskStatus.completed
            : TaskStatus.planned,
      );
      await _taskStore.updateTask(updatedTask);
    } finally {
      _clearDragState();
    }
  }

  @action
  void cancelDrag() {
    _clearDragState();
  }

  void _clearDragState() {
    draggedTaskId = null;
    dragOffset = null;
    lastDragTop = null;
    initialDragY = null;
    draggedTask = null;
    draggedDuration = 30;
    draggedColorHex = '#FCD34D';
    hasMoved = false;
  }

  // --- Time & layout (pure helpers) ---
  (int hour, int minute) timeFromPosition(double top) {
    final adjustedTop = (top - 4).clamp(
      0.0,
      (endHour - startHour + 1) * timelineHourHeight,
    );
    final totalMinutes = (adjustedTop / timelineHourHeight) * 60;
    final hour = startHour + (totalMinutes ~/ 60);
    final minute = (totalMinutes % 60).round();
    final clampedHour = hour.clamp(startHour, endHour);
    final clampedMinute = minute.clamp(0, 59);
    return (clampedHour, clampedMinute);
  }

  double taskTopFromTime(int hour, int minute) {
    final slotIndex = hour - startHour;
    final baseTop = slotIndex * timelineHourHeight;
    final minuteOffset = (minute / 60) * timelineHourHeight;
    return baseTop + minuteOffset + 4;
  }

  double taskHeightFromDuration(int duration) {
    final height = (duration / 60) * timelineHourHeight - 8;
    return height < 65 ? 65 : height;
  }

  static PlannedBlock _plannedBlockForHour(int hour) {
    if (hour < 12) return PlannedBlock.morning;
    if (hour < 18) return PlannedBlock.afternoon;
    return PlannedBlock.evening;
  }
}
