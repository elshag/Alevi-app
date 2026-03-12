import 'package:injectable/injectable.dart';
import 'package:mobx/mobx.dart';

import '../../domain/entities/task.dart';
import '../../domain/entities/task_status.dart';
import '../../domain/stores/task_store.dart';
import '../../core/injection/injection.dart';
part 'add_task_store.g.dart';

@singleton
class AddTaskStore = _AddTaskStore with _$AddTaskStore;

class AddTaskSubmissionResult {
  final bool success;
  final bool isEstimateTooSmall;

  const AddTaskSubmissionResult({
    required this.success,
    this.isEstimateTooSmall = false,
  });
}

abstract class _AddTaskStore with Store {
  final TaskStore _taskStore;

  _AddTaskStore(this._taskStore);

  @observable
  String title = '';

  @observable
  String description = '';

  @observable
  String timeEstimateText = '';

  @observable
  String priority = 'medium';

  @observable
  DateTime? reminder;

  @computed
  bool get canSubmit => title.trim().isNotEmpty;

  @computed
  int? get estimate {
    final text = timeEstimateText.trim();
    if (text.isEmpty) return null;
    final value = int.tryParse(text);
    if (value == null || value <= 0) return null;
    return value;
  }

  @computed
  bool get isEstimateTooSmall {
    final value = estimate;
    return value != null && value < 10;
  }

  @action
  void setTitle(String value) {
    title = value;
  }

  @action
  void setDescription(String value) {
    description = value;
  }

  @action
  void setTimeEstimateText(String value) {
    timeEstimateText = value;
  }

  @action
  void setPriority(String value) {
    priority = value;
  }

  @action
  void setReminder(DateTime? value) {
    reminder = value;
  }

  PlannedBlock _getPlannedBlockFromReminder(DateTime reminder) {
    final hour = reminder.hour;
    if (hour >= 6 && hour < 12) {
      return PlannedBlock.morning;
    } else if (hour >= 12 && hour < 17) {
      return PlannedBlock.afternoon;
    } else if (hour >= 17 && hour < 22) {
      return PlannedBlock.evening;
    }
    return PlannedBlock.morning;
  }

  PlannedBlock _getPlannedBlockFromHour(int hour) {
    if (hour < 12) {
      return PlannedBlock.morning;
    } else if (hour < 18) {
      return PlannedBlock.afternoon;
    } else {
      return PlannedBlock.evening;
    }
  }

  @action
  Future<AddTaskSubmissionResult> submit({
    DateTime? prefillDate,
    int? prefillHour,
  }) async {
    if (!canSubmit) {
      return const AddTaskSubmissionResult(success: false);
    }

    if (isEstimateTooSmall) {
      return const AddTaskSubmissionResult(
        success: false,
        isEstimateTooSmall: true,
      );
    }

    int? estimateValue = estimate;

    PlannedBlock? plannedBlock;
    TaskStatus status = TaskStatus.todo;
    DateTime? plannedForDate;
    DateTime? startTime;
    DateTime? endTime;

    if (prefillDate != null && prefillHour != null) {
      final clampedHour = prefillHour.clamp(6, 23);
      final dateOnly = DateTime(
        prefillDate.year,
        prefillDate.month,
        prefillDate.day,
      );

      final effectiveEstimate = estimateValue ?? 30;
      final start = DateTime(
        dateOnly.year,
        dateOnly.month,
        dateOnly.day,
        clampedHour,
        0,
      );
      final end = start.add(Duration(minutes: effectiveEstimate));

      plannedForDate = dateOnly;
      startTime = start;
      endTime = end;
      plannedBlock = _getPlannedBlockFromHour(clampedHour);
      status = TaskStatus.planned;
      estimateValue = effectiveEstimate;
    } else if (reminder != null) {
      plannedBlock = _getPlannedBlockFromReminder(reminder!);
      status = TaskStatus.planned;
    }

    final newTask = Task(
      id: '',
      title: title.trim(),
      description: description.trim().isEmpty ? null : description.trim(),
      status: status,
      priority: priority,
      estimate: estimateValue,
      reminder: reminder,
      plannedBlock: plannedBlock,
      plannedForDate: plannedForDate,
      startTime: startTime,
      endTime: endTime,
    );

    await _taskStore.addTask(newTask);

    return const AddTaskSubmissionResult(success: true);
  }

  @action
  void reset() {
    title = '';
    description = '';
    timeEstimateText = '';
    priority = 'medium';
    reminder = null;
  }
}
