import 'task.dart';
import 'task_status.dart' show PlannedBlock;

class DraftPlan {
  final Map<PlannedBlock, List<PlannedTaskItem>> tasksByBlock;
  final List<Task> unplannedTasks;
  final List<String> explanations;

  DraftPlan({
    required this.tasksByBlock,
    required this.unplannedTasks,
    required this.explanations,
  });

  int get totalPlannedTasks {
    return tasksByBlock.values.fold(0, (sum, tasks) => sum + tasks.length);
  }
}

class PlannedTaskItem {
  final Task task;
  final PlannedBlock plannedBlock;
  final int order;

  PlannedTaskItem({
    required this.task,
    required this.plannedBlock,
    required this.order,
  });
}

