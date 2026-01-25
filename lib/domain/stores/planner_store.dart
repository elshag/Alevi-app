import 'package:mobx/mobx.dart';
import 'package:injectable/injectable.dart';
import '../entities/schedule_item.dart';
import '../entities/task.dart';
import '../entities/task_status.dart';
import 'task_store.dart';

part 'planner_store.g.dart';

@singleton
class PlannerStore = _PlannerStore with _$PlannerStore;

abstract class _PlannerStore with Store {
  final TaskStore _taskStore;

  _PlannerStore(this._taskStore) {
    _init();
  }

  void _init() {
    reaction((_) => _taskStore.tasks, (_) {
      _updateSchedule();
    });
    _updateSchedule();
  }

  @observable
  DateTime selectedDate = DateTime.now();

  @observable
  DateTime? rangeStart;

  @observable
  DateTime? rangeEnd;

  @observable
  ObservableList<SchedulePeriod> schedule = ObservableList<SchedulePeriod>.of([]);

  @observable
  ObservableMap<DateTime, ObservableList<SchedulePeriod>> plannedByDate = ObservableMap<DateTime, ObservableList<SchedulePeriod>>.of({});

  @observable
  bool isLoading = false;

  @computed
  List<DateTime> get selectedRangeDays {
    if (rangeStart == null || rangeEnd == null) {
      return [selectedDate];
    }
    final start = rangeStart!.isBefore(rangeEnd!) ? rangeStart! : rangeEnd!;
    final end = rangeStart!.isBefore(rangeEnd!) ? rangeEnd! : rangeStart!;
    final days = <DateTime>[];
    var current = DateTime(start.year, start.month, start.day);
    final endDate = DateTime(end.year, end.month, end.day);
    while (!current.isAfter(endDate)) {
      days.add(current);
      current = current.add(const Duration(days: 1));
    }
    return days;
  }

  @computed
  bool get hasRange => rangeStart != null && rangeEnd != null;

  @action
  void setSelectedDate(DateTime date) {
    selectedDate = date;
    if (hasRange) {
      rangeStart = null;
      rangeEnd = null;
    }
    _updateSchedule();
  }

  @action
  void handleDateTap(DateTime date) {
    if (rangeStart == null) {
      rangeStart = date;
      rangeEnd = null;
    } else if (rangeEnd == null) {
      rangeEnd = date;
      if (rangeEnd!.isBefore(rangeStart!)) {
        final temp = rangeStart;
        rangeStart = rangeEnd;
        rangeEnd = temp;
      }
      selectedDate = rangeStart!;
      _updateSchedule();
    } else {
      rangeStart = date;
      rangeEnd = null;
      selectedDate = date;
      _updateSchedule();
    }
  }

  @action
  void clearRange() {
    rangeStart = null;
    rangeEnd = null;
    _updateSchedule();
  }

  @action
  void _updateSchedule() {
    if (hasRange) {
      _updateMultiDaySchedule();
    } else {
      _updateSingleDaySchedule();
    }
  }

  void _updateSingleDaySchedule() {
    final todayTasks = _taskStore.todayTasks;
    
    final morningTasks = todayTasks
        .where((t) => t.plannedBlock == PlannedBlock.morning)
        .map((t) => ScheduleTask(
              title: t.title,
              time: _formatTime(t.startTime),
              duration: t.estimate != null ? '${t.estimate} min' : 'No estimate',
              taskId: t.id,
              task: t,
            ))
        .toList();

    final afternoonTasks = todayTasks
        .where((t) => t.plannedBlock == PlannedBlock.afternoon)
        .map((t) => ScheduleTask(
              title: t.title,
              time: _formatTime(t.startTime),
              duration: t.estimate != null ? '${t.estimate} min' : 'No estimate',
              taskId: t.id,
              task: t,
            ))
        .toList();

    final eveningTasks = todayTasks
        .where((t) => t.plannedBlock == PlannedBlock.evening)
        .map((t) => ScheduleTask(
              title: t.title,
              time: _formatTime(t.startTime),
              duration: t.estimate != null ? '${t.estimate} min' : 'No estimate',
              taskId: t.id,
              task: t,
            ))
        .toList();

    schedule = ObservableList<SchedulePeriod>.of([
      SchedulePeriod(
        period: "Morning",
        time: "6:00 AM - 12:00 PM",
        color: "#FCD34D",
        plannedBlock: PlannedBlock.morning,
        tasks: morningTasks,
      ),
      SchedulePeriod(
        period: "Afternoon",
        time: "12:00 PM - 6:00 PM",
        color: "#FB923C",
        plannedBlock: PlannedBlock.afternoon,
        tasks: afternoonTasks,
      ),
      SchedulePeriod(
        period: "Evening",
        time: "6:00 PM - 11:00 PM",
        color: "#818CF8",
        plannedBlock: PlannedBlock.evening,
        tasks: eveningTasks,
      ),
    ]);
  }

  void _updateMultiDaySchedule() {
    final newPlannedByDate = <DateTime, ObservableList<SchedulePeriod>>{};
    
    for (final date in selectedRangeDays) {
      final dateKey = DateTime(date.year, date.month, date.day);
      final tasksForDate = _getTasksForDate(date);
      
      final morningTasks = tasksForDate
          .where((t) => t.plannedBlock == PlannedBlock.morning && t.status != TaskStatus.completed)
          .map((t) => ScheduleTask(
                title: t.title,
                time: _formatTime(t.startTime),
                duration: t.estimate != null ? '${t.estimate} min' : 'No estimate',
                taskId: t.id,
                task: t,
              ))
          .toList();

      final afternoonTasks = tasksForDate
          .where((t) => t.plannedBlock == PlannedBlock.afternoon && t.status != TaskStatus.completed)
          .map((t) => ScheduleTask(
                title: t.title,
                time: _formatTime(t.startTime),
                duration: t.estimate != null ? '${t.estimate} min' : 'No estimate',
                taskId: t.id,
                task: t,
              ))
          .toList();

      final eveningTasks = tasksForDate
          .where((t) => t.plannedBlock == PlannedBlock.evening && t.status != TaskStatus.completed)
          .map((t) => ScheduleTask(
                title: t.title,
                time: _formatTime(t.startTime),
                duration: t.estimate != null ? '${t.estimate} min' : 'No estimate',
                taskId: t.id,
                task: t,
              ))
          .toList();

      newPlannedByDate[dateKey] = ObservableList<SchedulePeriod>.of([
        SchedulePeriod(
          period: "Morning",
          time: "6:00 AM - 12:00 PM",
          color: "#FCD34D",
          plannedBlock: PlannedBlock.morning,
          tasks: morningTasks,
        ),
        SchedulePeriod(
          period: "Afternoon",
          time: "12:00 PM - 6:00 PM",
          color: "#FB923C",
          plannedBlock: PlannedBlock.afternoon,
          tasks: afternoonTasks,
        ),
        SchedulePeriod(
          period: "Evening",
          time: "6:00 PM - 11:00 PM",
          color: "#818CF8",
          plannedBlock: PlannedBlock.evening,
          tasks: eveningTasks,
        ),
      ]);
    }
    
    plannedByDate = ObservableMap<DateTime, ObservableList<SchedulePeriod>>.of(newPlannedByDate);
    
    if (selectedRangeDays.isNotEmpty) {
      final firstDay = selectedRangeDays.first;
      final firstDayKey = DateTime(firstDay.year, firstDay.month, firstDay.day);
      schedule = plannedByDate[firstDayKey] ?? ObservableList<SchedulePeriod>.of([]);
    }
  }

  List<Task> _getTasksForDate(DateTime date) {
    final allTasks = _taskStore.tasks;
    final dateKey = DateTime(date.year, date.month, date.day);
    
    if (plannedByDate.containsKey(dateKey)) {
      final periods = plannedByDate[dateKey]!;
      final taskIds = periods.expand((p) => p.tasks.map((t) => t.taskId)).whereType<String>().toSet();
      return allTasks.where((t) => taskIds.contains(t.id)).toList();
    }
    
    return allTasks;
  }

  String _formatTime(DateTime? time) {
    if (time == null) return 'Not scheduled';
    final hour = time.hour;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    return '$displayHour:$minute $period';
  }

  @action
  void setPlannedTasksForDate(DateTime date, Map<String, PlannedBlock> taskBlocks) {
    final dateKey = DateTime(date.year, date.month, date.day);
    final tasksForDate = <Task>[];
    
    for (final entry in taskBlocks.entries) {
      final task = _taskStore.tasks.firstWhere((t) => t.id == entry.key, orElse: () => throw Exception('Task not found'));
      tasksForDate.add(task);
    }
    
    final morningTasks = tasksForDate
        .where((t) => taskBlocks[t.id] == PlannedBlock.morning)
        .map((t) => ScheduleTask(
              title: t.title,
              time: _formatTime(t.startTime),
              duration: t.estimate != null ? '${t.estimate} min' : 'No estimate',
              taskId: t.id,
              task: t,
            ))
        .toList();

    final afternoonTasks = tasksForDate
        .where((t) => taskBlocks[t.id] == PlannedBlock.afternoon)
        .map((t) => ScheduleTask(
              title: t.title,
              time: _formatTime(t.startTime),
              duration: t.estimate != null ? '${t.estimate} min' : 'No estimate',
              taskId: t.id,
              task: t,
            ))
        .toList();

    final eveningTasks = tasksForDate
        .where((t) => taskBlocks[t.id] == PlannedBlock.evening)
        .map((t) => ScheduleTask(
              title: t.title,
              time: _formatTime(t.startTime),
              duration: t.estimate != null ? '${t.estimate} min' : 'No estimate',
              taskId: t.id,
              task: t,
            ))
        .toList();

    plannedByDate[dateKey] = ObservableList<SchedulePeriod>.of([
      SchedulePeriod(
        period: "Morning",
        time: "6:00 AM - 12:00 PM",
        color: "#FCD34D",
        plannedBlock: PlannedBlock.morning,
        tasks: morningTasks,
      ),
      SchedulePeriod(
        period: "Afternoon",
        time: "12:00 PM - 6:00 PM",
        color: "#FB923C",
        plannedBlock: PlannedBlock.afternoon,
        tasks: afternoonTasks,
      ),
      SchedulePeriod(
        period: "Evening",
        time: "6:00 PM - 11:00 PM",
        color: "#818CF8",
        plannedBlock: PlannedBlock.evening,
        tasks: eveningTasks,
      ),
    ]);
    
    _updateSchedule();
  }

  @computed
  List<Task> get unplannedTasks => _taskStore.unplannedTasks;

  @computed
  bool get hasUnplannedTasks => unplannedTasks.isNotEmpty;

  @action
  Future<void> scheduleTask(Task task, int hour) async {
    final scheduleHour = hour.clamp(6, 23);
    
    final scheduledTasksForDate = _taskStore.tasks.where((t) {
      if (t.id == task.id) return false;
      
      if (t.startTime == null || t.endTime == null) return false;
      if (t.status != TaskStatus.planned && t.status != TaskStatus.inProgress) return false;
      
      final taskDate = DateTime(
        t.startTime!.year,
        t.startTime!.month,
        t.startTime!.day,
      );
      final selectedDateOnly = DateTime(
        selectedDate.year,
        selectedDate.month,
        selectedDate.day,
      );
      return taskDate.isAtSameMomentAs(selectedDateOnly);
    }).toList();
    
    DateTime? latestEndTime;
    for (final scheduledTask in scheduledTasksForDate) {
      if (scheduledTask.endTime != null) {
        if (latestEndTime == null || 
            scheduledTask.endTime!.isAfter(latestEndTime)) {
          latestEndTime = scheduledTask.endTime;
        }
      }
    }
    
    DateTime scheduleDate;
    if (latestEndTime != null) {
      scheduleDate = latestEndTime;
      
      if (scheduleDate.hour >= 24) {
        scheduleDate = DateTime(
          selectedDate.year,
          selectedDate.month,
          selectedDate.day,
          23,
          0,
        );
      }
    } else {
      scheduleDate = DateTime(
        selectedDate.year,
        selectedDate.month,
        selectedDate.day,
        scheduleHour,
        0,
      );
    }
    
    PlannedBlock plannedBlock;
    final finalHour = scheduleDate.hour;
    if (finalHour < 12) {
      plannedBlock = PlannedBlock.morning;
    } else if (finalHour < 18) {
      plannedBlock = PlannedBlock.afternoon;
    } else {
      plannedBlock = PlannedBlock.evening;
    }
    
    final estimate = task.estimate ?? 30;
    final endTime = scheduleDate.add(Duration(minutes: estimate));
    
    final updatedTask = task.copyWith(
      startTime: scheduleDate,
      endTime: endTime,
      plannedBlock: plannedBlock,
      plannedForDate: selectedDate,
      estimate: estimate,
      status: TaskStatus.planned,
    );
    
    await _taskStore.updateTask(updatedTask);
  }
}
