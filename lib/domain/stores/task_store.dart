import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:mobx/mobx.dart';

import '../../core/injection/injection.dart';
import '../../core/services/analytics_events.dart';
import '../../core/services/analytics_service.dart';
import '../../core/services/app_date_service.dart';
import '../../core/services/reminder_service.dart';
import '../../core/services/task_timer_service.dart';
import '../../data/datasources/task_firestore_service.dart';
import '../entities/task.dart';
import '../entities/task_status.dart';
import 'auth_store.dart';

part 'task_store.g.dart';

@singleton
class TaskStore = _TaskStore with _$TaskStore;

abstract class _TaskStore with Store {
  final TaskFirestoreService _taskFirestoreService;
  final AuthStore _authStore;
  final TaskTimerService _taskTimerService;
  final AppDateService _appDateService;
  final ReminderService _reminderService;
  StreamSubscription<List<Task>>? _tasksSubscription;

  _TaskStore(
    this._taskFirestoreService,
    this._authStore,
    this._taskTimerService,
    this._appDateService,
    this._reminderService,
  ) {
    _init();
  }

  void _init() {
    final auth = _authStore.auth;
    if (auth != null) {
      _subscribeToTasks(auth.user.id);
    }

    reaction((_) => _authStore.auth, (auth) {
      if (auth != null) {
        _subscribeToTasks(auth.user.id);
      } else {
        _unsubscribeFromTasks();
        runInAction(() {
          tasks.clear();
        });
      }
    });
  }

  void _subscribeToTasks(String userId) {
    _unsubscribeFromTasks();
    _tasksSubscription = _taskFirestoreService.getTasksStream(userId).listen((
      firebaseTasks,
    ) {
      runInAction(() {
        final oldTaskIds = tasks.map((t) => t.id).toSet();
        final newTaskIds = firebaseTasks.map((t) => t.id).toSet();
        final removedTaskIds = oldTaskIds.difference(newTaskIds);
        for (final taskId in removedTaskIds) {
          _taskTimerService.cancelNotificationForTask(taskId);
        }

        tasks = ObservableList<Task>.of(firebaseTasks);

        _processTasksForNotifications(firebaseTasks);
      });
    });
  }

  void _processTasksForNotifications(List<Task> taskList) {
    for (final task in taskList) {
      if (task.isInProgress &&
          task.estimate != null &&
          task.startedAt != null) {
        _taskTimerService.scheduleNotificationForTask(task);
      } else {
        _taskTimerService.cancelNotificationForTask(task.id);
      }
    }
  }

  void _unsubscribeFromTasks() {
    _tasksSubscription?.cancel();
    _tasksSubscription = null;
  }

  @observable
  ObservableList<Task> tasks = ObservableList<Task>.of([]);

  @observable
  bool isLoading = false;

  @observable
  String? errorMessage;

  @computed
  int get completedCount => tasks.where((t) => t.completed).length;

  bool _isTaskForToday(Task task) {
    if (task.plannedForDate != null &&
        _appDateService.isToday(task.plannedForDate!)) {
      return true;
    }
    if (task.createdAt != null && _appDateService.isToday(task.createdAt!)) {
      return true;
    }
    return false;
  }

  @computed
  List<Task> get todayTasksForProgress {
    return tasks.where(_isTaskForToday).toList();
  }

  @computed
  int get todayCompletedCount =>
      todayTasksForProgress.where((t) => t.completed).length;

  @computed
  double get progress {
    final todayTasks = todayTasksForProgress;
    if (todayTasks.isEmpty) return 0.0;
    return (todayCompletedCount / todayTasks.length) * 100;
  }

  @action
  Future<void> completeTask(String id) async {
    final auth = _authStore.auth;
    if (auth == null) return;
    final userId = auth.user.id;

    final index = tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      final task = tasks[index];
      if (task.status == TaskStatus.completed) {
        return;
      }

      final updatedTask = task.copyWith(status: TaskStatus.completed);
      try {
        await _taskFirestoreService.updateTask(userId, updatedTask);
        await _taskTimerService.cancelNotificationForTask(id);
        debugPrint('Task "$id" automatically completed');
      } catch (e) {
        debugPrint('Error completing task: $e');
        errorMessage = 'Failed to complete task';
      }
    }
  }

  @action
  Future<bool> startTask(String id) async {
    final auth = _authStore.auth;
    if (auth == null) return false;
    final userId = auth.user.id;

    final index = tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      final task = tasks[index];
      if (task.status != TaskStatus.inProgress &&
          task.status != TaskStatus.completed) {
        if (task.estimate == null || task.estimate! < 10) {
          return false;
        }

        final startTime = DateTime.now();
        debugPrint(
          '═══════════════════════════════════════════════════════════',
        );
        debugPrint('Starting task: "${task.title}" at $startTime');
        debugPrint('Task duration: ${task.totalTimeMinutes} minutes');
        debugPrint('Notifications will be scheduled from this start time');
        debugPrint(
          '═══════════════════════════════════════════════════════════',
        );

        final updatedTask = task.copyWith(
          status: TaskStatus.inProgress,
          startedAt: startTime,
        );
        try {
          await _taskFirestoreService.updateTask(userId, updatedTask);
          if (updatedTask.estimate != null) {
            await _taskTimerService.scheduleNotificationForTask(updatedTask);
            debugPrint('Task started and notifications scheduled successfully');
          } else {
            debugPrint(
              'Task started without estimate - no notifications scheduled',
            );
          }
          return true;
        } catch (e) {
          debugPrint('Error starting task: $e');
          errorMessage = 'Failed to start task';
          return false;
        }
      }
    }
    return false;
  }

  @action
  Future<void> addTask(Task task) async {
    final auth = _authStore.auth;
    if (auth == null) {
      errorMessage = 'You must be logged in to add tasks';
      return;
    }
    final userId = auth.user.id;

    try {
      isLoading = true;
      errorMessage = null;
      final createdTask = await _taskFirestoreService.createTask(userId, task);
      getIt<AnalyticsService>().logEvent(
        name: AnalyticsEvents.taskCreated,
        parameters: {AnalyticsParams.taskId: createdTask.id},
      );

      if (createdTask.reminder != null) {
        await _reminderService.scheduleReminder(
          taskId: createdTask.id,
          taskTitle: createdTask.title,
          reminderTime: createdTask.reminder!,
        );
      }
    } catch (e) {
      debugPrint('Error adding task: $e');
      errorMessage = 'Failed to add task';
    } finally {
      isLoading = false;
    }
  }

  @action
  Future<void> removeTask(String id) async {
    final auth = _authStore.auth;
    if (auth == null) return;
    final userId = auth.user.id;

    try {
      await _reminderService.cancelReminder(id);
      await _taskFirestoreService.deleteTask(userId, id);
      getIt<AnalyticsService>().logEvent(
        name: AnalyticsEvents.taskDeleted,
        parameters: {AnalyticsParams.taskId: id},
      );
    } catch (e) {
      debugPrint('Error removing task: $e');
      errorMessage = 'Failed to remove task';
    }
  }

  @action
  Future<void> updateTask(Task task) async {
    final auth = _authStore.auth;
    if (auth == null) return;
    final userId = auth.user.id;

    try {
      final oldTask = tasks.firstWhere(
        (t) => t.id == task.id,
        orElse: () => task,
      );

      await _taskFirestoreService.updateTask(userId, task);

      if (oldTask.reminder != task.reminder) {
        if (oldTask.reminder != null) {
          await _reminderService.cancelReminder(task.id);
        }
        if (task.reminder != null) {
          await _reminderService.scheduleReminder(
            taskId: task.id,
            taskTitle: task.title,
            reminderTime: task.reminder!,
          );
        }
      }
    } catch (e) {
      debugPrint('Error updating task: $e');
      errorMessage = 'Failed to update task';
    }
  }

  @action
  Future<int> moveTasksOutsideDayRangeToNextDay(
    int startMinutes,
    int endMinutes,
  ) async {
    final auth = _authStore.auth;
    if (auth == null) return 0;

    int movedCount = 0;
    for (final task in tasks) {
      if (task.plannedForDate == null || task.startTime == null) {
        continue;
      }

      final plannedDate = task.plannedForDate!;
      final startTime = task.startTime!;
      if (startTime.year != plannedDate.year ||
          startTime.month != plannedDate.month ||
          startTime.day != plannedDate.day) {
        continue;
      }

      final taskMinutes = startTime.hour * 60 + startTime.minute;
      if (taskMinutes >= startMinutes && taskMinutes < endMinutes) {
        continue;
      }

      final nextDate = DateTime(
        plannedDate.year,
        plannedDate.month,
        plannedDate.day + 1,
      );
      final startHour = startMinutes ~/ 60;
      final startMin = startMinutes % 60;
      final newStartTime = DateTime(
        nextDate.year,
        nextDate.month,
        nextDate.day,
        startHour,
        startMin,
      );
      final duration = task.estimate ?? 30;
      final newEndTime = newStartTime.add(Duration(minutes: duration));
      final plannedBlock = _plannedBlockForHour(startHour);

      final updatedTask = task.copyWith(
        plannedForDate: nextDate,
        startTime: newStartTime,
        endTime: newEndTime,
        plannedBlock: plannedBlock,
      );
      await updateTask(updatedTask);
      movedCount++;
    }
    return movedCount;
  }

  static PlannedBlock _plannedBlockForHour(int hour) {
    if (hour < 12) return PlannedBlock.morning;
    if (hour < 18) return PlannedBlock.afternoon;
    return PlannedBlock.evening;
  }

  @action
  Future<void> extendTaskTime(String id, int minutes) async {
    final auth = _authStore.auth;
    if (auth == null) return;
    final userId = auth.user.id;

    final index = tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      final task = tasks[index];
      final newExtendedMinutes = task.extendedMinutes + minutes;
      final updatedTask = task.copyWith(extendedMinutes: newExtendedMinutes);

      try {
        await _taskFirestoreService.updateTask(userId, updatedTask);
        await _taskTimerService.scheduleNotificationForTask(updatedTask);
        debugPrint(
          'Extended task "$id" by $minutes minutes. Total extended: $newExtendedMinutes',
        );
      } catch (e) {
        debugPrint('Error extending task time: $e');
        errorMessage = 'Failed to extend task time';
      }
    }
  }

  @action
  Future<void> markPartialProgress(String id) async {
    final auth = _authStore.auth;
    if (auth == null) return;
    final userId = auth.user.id;

    final index = tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      final task = tasks[index];
      final updatedTask = task.copyWith(status: TaskStatus.partial);
      try {
        await _taskFirestoreService.updateTask(userId, updatedTask);
        await _taskTimerService.cancelNotificationForTask(id);
        debugPrint('Marked partial progress for task "$id"');
      } catch (e) {
        debugPrint('Error marking partial progress: $e');
        errorMessage = 'Failed to mark partial progress';
      }
    }
  }

  @action
  Future<void> planTask(
    String id,
    PlannedBlock plannedBlock, {
    int? estimate,
  }) async {
    final auth = _authStore.auth;
    if (auth == null) return;
    final userId = auth.user.id;

    final index = tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      final task = tasks[index];
      final updatedTask = task.copyWith(
        status: TaskStatus.planned,
        plannedBlock: plannedBlock,
        estimate: estimate ?? task.estimate,
      );
      try {
        await _taskFirestoreService.updateTask(userId, updatedTask);
        debugPrint('Planned task "$id" to ${plannedBlock.name}');
      } catch (e) {
        debugPrint('Error planning task: $e');
        errorMessage = 'Failed to plan task';
      }
    }
  }

  @action
  Future<void> planTaskForToday(String id, PlannedBlock plannedBlock) async {
    final auth = _authStore.auth;
    if (auth == null) return;
    final userId = auth.user.id;

    final index = tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      final task = tasks[index];
      final today = DateTime(
        DateTime.now().year,
        DateTime.now().month,
        DateTime.now().day,
      );
      final updatedTask = task.copyWith(
        status: TaskStatus.planned,
        plannedBlock: plannedBlock,
        plannedForDate: today,
        clearStartedAt: true,
      );
      try {
        await _taskFirestoreService.updateTask(userId, updatedTask);
        debugPrint('Moved task "$id" to today\'s plan (${plannedBlock.name})');
      } catch (e) {
        debugPrint('Error moving task to today: $e');
        errorMessage = 'Failed to add task to today\'s plan';
      }
    }
  }

  @action
  Future<void> planTaskForTodayUsingCurrentTimeBlock(String id) async {
    await planTaskForToday(id, _plannedBlockForHour(DateTime.now().hour));
  }

  @action
  Future<void> unplanTask(String id) async {
    final auth = _authStore.auth;
    if (auth == null) return;
    final userId = auth.user.id;

    final index = tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      final task = tasks[index];
      final updatedTask = task.copyWith(
        status: TaskStatus.todo,
        plannedBlock: null,
        clearPlannedForDate: true,
      );
      try {
        await _taskFirestoreService.updateTask(userId, updatedTask);
        debugPrint('Unplanned task "$id"');
      } catch (e) {
        debugPrint('Error unplanning task: $e');
        errorMessage = 'Failed to unplan task';
      }
    }
  }

  @action
  Future<void> updateTaskEstimate(String id, int? estimate) async {
    final auth = _authStore.auth;
    if (auth == null) return;
    final userId = auth.user.id;

    final index = tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      final task = tasks[index];
      final updatedTask = task.copyWith(estimate: estimate);
      try {
        await _taskFirestoreService.updateTask(userId, updatedTask);
        debugPrint('Updated estimate for task "$id" to ${estimate ?? "null"}');
      } catch (e) {
        debugPrint('Error updating task estimate: $e');
        errorMessage = 'Failed to update estimate';
      }
    }
  }

  @action
  Future<void> updateTaskPriority(String id, String priority) async {
    final auth = _authStore.auth;
    if (auth == null) return;
    final userId = auth.user.id;

    final index = tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      final task = tasks[index];
      final updatedTask = task.copyWith(priority: priority);
      try {
        await _taskFirestoreService.updateTask(userId, updatedTask);
        debugPrint('Updated priority for task "$id" to $priority');
      } catch (e) {
        debugPrint('Error updating task priority: $e');
        errorMessage = 'Failed to update priority';
      }
    }
  }

  @action
  Future<void> applyAiPlan(Map<String, PlannedBlock> taskBlocks) async {
    final auth = _authStore.auth;
    if (auth == null) return;
    final userId = auth.user.id;

    try {
      isLoading = true;
      errorMessage = null;

      for (final entry in taskBlocks.entries) {
        final taskId = entry.key;
        final plannedBlock = entry.value;

        final index = tasks.indexWhere((t) => t.id == taskId);
        if (index != -1) {
          final task = tasks[index];
          final updatedTask = task.copyWith(
            plannedBlock: plannedBlock,
            status: task.status == TaskStatus.todo
                ? TaskStatus.planned
                : task.status,
          );
          await _taskFirestoreService.updateTask(userId, updatedTask);
        }
      }

      debugPrint('Applied AI plan for ${taskBlocks.length} tasks');
    } catch (e) {
      debugPrint('Error applying AI plan: $e');
      errorMessage = 'Failed to apply plan';
    } finally {
      isLoading = false;
    }
  }

  @computed
  List<Task> get unplannedTasks => tasks.where((t) => t.isUnplanned).toList();

  @computed
  List<Task> get plannedTasks => tasks.where((t) => t.isPlanned).toList();

  @computed
  List<Task> get tasksForHome => tasks.where((t) => !t.isUnplanned).toList();

  @computed
  List<Task> get tasksByMorning =>
      tasks.where((t) => t.plannedBlock == PlannedBlock.morning).toList();

  @computed
  List<Task> get tasksByAfternoon =>
      tasks.where((t) => t.plannedBlock == PlannedBlock.afternoon).toList();

  @computed
  List<Task> get tasksByEvening =>
      tasks.where((t) => t.plannedBlock == PlannedBlock.evening).toList();

  @computed
  List<Task> get todayTasks {
    return tasks.where((task) {
      if (task.status == TaskStatus.completed) return false;
      return _isTaskForToday(task);
    }).toList();
  }

  @computed
  List<Task> get todayActivePlannedTasks {
    return todayTasks
        .where(
          (task) =>
              (task.status == TaskStatus.todo ||
                  task.status == TaskStatus.planned ||
                  task.status == TaskStatus.inProgress) &&
              !task.isUnplanned,
        )
        .toList();
  }

  @computed
  List<Task> get unfinishedPreviousDayTasks {
    return tasks.where((task) {
      if (task.createdAt == null) return false;
      if (task.status == TaskStatus.completed) return false;
      if (task.status == TaskStatus.inProgress) return false;
      if (task.plannedBlock == null) return false;
      if (task.plannedForDate != null &&
          _appDateService.isToday(task.plannedForDate!)) {
        return false;
      }
      return _appDateService.isBeforeToday(task.createdAt!);
    }).toList();
  }

  @action
  Future<void> handleNotificationAction(String taskId, String actionId) async {
    debugPrint('Handling notification action: $actionId for task: $taskId');

    switch (actionId) {
      case 'mark_done':
        await completeTask(taskId);
        break;
      case 'extend_5':
        await extendTaskTime(taskId, 5);
        break;
      case 'extend_10':
        await extendTaskTime(taskId, 10);
        break;
      case 'extend_15':
        await extendTaskTime(taskId, 15);
        break;
      case 'mark_partial':
        await markPartialProgress(taskId);
        break;
      default:
        debugPrint('Unknown action: $actionId');
    }
  }

  void dispose() {
    _unsubscribeFromTasks();
  }
}
