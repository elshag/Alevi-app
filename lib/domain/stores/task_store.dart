import 'package:mobx/mobx.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter/foundation.dart';
import '../entities/task.dart';
import '../../data/datasources/task_firestore_service.dart';
import '../../core/services/task_timer_service.dart';
import 'auth_store.dart';
import 'dart:async';

part 'task_store.g.dart';

@singleton
class TaskStore = _TaskStore with _$TaskStore;

abstract class _TaskStore with Store {
  final TaskFirestoreService _taskFirestoreService;
  final AuthStore _authStore;
  final TaskTimerService _taskTimerService;
  StreamSubscription<List<Task>>? _tasksSubscription;

  _TaskStore(this._taskFirestoreService, this._authStore, this._taskTimerService) {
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
    _tasksSubscription = _taskFirestoreService
        .getTasksStream(userId)
        .listen((firebaseTasks) {
      runInAction(() {
        // Cancel notifications for tasks that are no longer in the list
        final oldTaskIds = tasks.map((t) => t.id).toSet();
        final newTaskIds = firebaseTasks.map((t) => t.id).toSet();
        final removedTaskIds = oldTaskIds.difference(newTaskIds);
        for (final taskId in removedTaskIds) {
          _taskTimerService.cancelNotificationForTask(taskId);
        }

        tasks = ObservableList<Task>.of(firebaseTasks);
        
        // Process tasks for notifications
        _processTasksForNotifications(firebaseTasks);
      });
    });
  }

  void _processTasksForNotifications(List<Task> taskList) {
    for (final task in taskList) {
      if (task.startedAt != null && !task.completed) {
        // Task is active, schedule notification
        _taskTimerService.scheduleNotificationForTask(task);
      } else {
        // Task is not active, cancel notification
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

  @computed
  double get progress =>
      tasks.isEmpty ? 0.0 : (completedCount / tasks.length) * 100;

  @action
  Future<void> toggleTask(String id) async {
    final auth = _authStore.auth;
    if (auth == null) return;
    final userId = auth.user.id;

    final index = tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      final task = tasks[index];
      final updatedTask = task.copyWith(completed: !task.completed);
      try {
        await _taskFirestoreService.updateTask(userId, updatedTask);
        // Cancel notification if task is completed
        if (updatedTask.completed) {
          await _taskTimerService.cancelNotificationForTask(id);
        }
      } catch (e) {
        debugPrint('Error toggling task: $e');
        errorMessage = 'Failed to update task';
      }
    }
  }

  @action
  Future<void> startTask(String id) async {
    final auth = _authStore.auth;
    if (auth == null) return;
    final userId = auth.user.id;

    final index = tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      final task = tasks[index];
      if (task.startedAt == null && !task.completed) {
        final startTime = DateTime.now();
        debugPrint('═══════════════════════════════════════════════════════════');
        debugPrint('Starting task: "${task.title}" at $startTime');
        debugPrint('Task duration: ${task.totalTimeMinutes} minutes');
        debugPrint('Notifications will be scheduled from this start time');
        debugPrint('═══════════════════════════════════════════════════════════');
        
        final updatedTask = task.copyWith(startedAt: startTime);
        try {
          await _taskFirestoreService.updateTask(userId, updatedTask);
          // Schedule notifications based on the start time (when user clicked start)
          await _taskTimerService.scheduleNotificationForTask(updatedTask);
          debugPrint('Task started and notifications scheduled successfully');
        } catch (e) {
          debugPrint('Error starting task: $e');
          errorMessage = 'Failed to start task';
        }
      }
    }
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
      await _taskFirestoreService.createTask(userId, task);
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
      await _taskFirestoreService.deleteTask(userId, id);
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
      await _taskFirestoreService.updateTask(userId, task);
    } catch (e) {
      debugPrint('Error updating task: $e');
      errorMessage = 'Failed to update task';
    }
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
        debugPrint('Extended task "$id" by $minutes minutes. Total extended: $newExtendedMinutes');
      } catch (e) {
        debugPrint('Error extending task time: $e');
        errorMessage = 'Failed to extend task time';
      }
    }
  }

  @action
  Future<void> markPartialProgress(String id) async {
    final index = tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      try {
        await _taskTimerService.cancelNotificationForTask(id);
        debugPrint('Marked partial progress for task "$id"');
      } catch (e) {
        debugPrint('Error marking partial progress: $e');
        errorMessage = 'Failed to mark partial progress';
      }
    }
  }

  @action
  Future<void> handleNotificationAction(String taskId, String actionId) async {
    debugPrint('Handling notification action: $actionId for task: $taskId');
    
    switch (actionId) {
      case 'mark_done':
        await toggleTask(taskId);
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
