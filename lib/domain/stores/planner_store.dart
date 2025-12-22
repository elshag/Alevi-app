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
  ObservableList<SchedulePeriod> schedule = ObservableList<SchedulePeriod>.of([]);

  @observable
  bool isLoading = false;

  @action
  void setSelectedDate(DateTime date) {
    selectedDate = date;
    _updateSchedule();
  }

  @action
  void _updateSchedule() {
    final allTasks = _taskStore.tasks;
    
    final morningTasks = allTasks
        .where((t) => t.plannedBlock == PlannedBlock.morning && t.status != TaskStatus.completed)
        .map((t) => ScheduleTask(
              title: t.title,
              time: _formatTime(t.startTime),
              duration: t.estimate != null ? '${t.estimate} min' : 'No estimate',
              taskId: t.id,
              task: t,
            ))
        .toList();

    final afternoonTasks = allTasks
        .where((t) => t.plannedBlock == PlannedBlock.afternoon && t.status != TaskStatus.completed)
        .map((t) => ScheduleTask(
              title: t.title,
              time: _formatTime(t.startTime),
              duration: t.estimate != null ? '${t.estimate} min' : 'No estimate',
              taskId: t.id,
              task: t,
            ))
        .toList();

    final eveningTasks = allTasks
        .where((t) => t.plannedBlock == PlannedBlock.evening && t.status != TaskStatus.completed)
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

  String _formatTime(DateTime? time) {
    if (time == null) return 'Not scheduled';
    final hour = time.hour;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    return '$displayHour:$minute $period';
  }

  @computed
  List<Task> get unplannedTasks => _taskStore.unplannedTasks;

  @computed
  bool get hasUnplannedTasks => unplannedTasks.isNotEmpty;
}
