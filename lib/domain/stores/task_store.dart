import 'package:mobx/mobx.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter/foundation.dart';
import '../entities/task.dart';
import '../../data/datasources/task_firestore_service.dart';
import 'auth_store.dart';
import 'dart:async';

part 'task_store.g.dart';

@singleton
class TaskStore = _TaskStore with _$TaskStore;

abstract class _TaskStore with Store {
  final TaskFirestoreService _taskFirestoreService;
  final AuthStore _authStore;
  StreamSubscription<List<Task>>? _tasksSubscription;

  _TaskStore(this._taskFirestoreService, this._authStore) {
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
        tasks = ObservableList<Task>.of(firebaseTasks);
      });
    });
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
      } catch (e) {
        debugPrint('Error toggling task: $e');
        errorMessage = 'Failed to update task';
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

  void dispose() {
    _unsubscribeFromTasks();
  }
}
