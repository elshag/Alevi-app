import 'task.dart';
import 'task_status.dart';

class ScheduleTask {
  final String title;
  final String time;
  final String duration;
  final String? taskId;
  final Task? task; 

  ScheduleTask({
    required this.title,
    required this.time,
    required this.duration,
    this.taskId,
    this.task,
  });
}

class SchedulePeriod {
  final String period; 
  final String time;
  final String color;
  final PlannedBlock plannedBlock; // Enum identifier for the period
  final List<ScheduleTask> tasks;

  SchedulePeriod({
    required this.period,
    required this.time,
    required this.color,
    required this.plannedBlock,
    required this.tasks,
  });
}

