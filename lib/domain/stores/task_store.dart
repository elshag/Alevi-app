import 'package:mobx/mobx.dart';
import 'package:injectable/injectable.dart';
import '../entities/task.dart';

part 'task_store.g.dart';

@singleton
class TaskStore = _TaskStore with _$TaskStore;

abstract class _TaskStore with Store {
  @observable
  ObservableList<Task> tasks = ObservableList<Task>.of([
    Task(
      id: 1,
      title: "Review project proposal",
      completed: false,
      priority: "high",
    ),
    Task(
      id: 2,
      title: "Team standup meeting",
      completed: true,
      priority: "medium",
    ),
    Task(
      id: 3,
      title: "Update documentation",
      completed: false,
      priority: "low",
    ),
    Task(
      id: 4,
      title: "Code review for PR #234",
      completed: false,
      priority: "high",
    ),
  ]);

  @computed
  int get completedCount => tasks.where((t) => t.completed).length;

  @computed
  double get progress =>
      tasks.isEmpty ? 0.0 : (completedCount / tasks.length) * 100;

  @action
  void toggleTask(int id) {
    final index = tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      tasks[index] = tasks[index].copyWith(completed: !tasks[index].completed);
    }
  }

  @action
  void addTask(Task task) {
    tasks.add(task);
  }

  @action
  void removeTask(int id) {
    tasks.removeWhere((t) => t.id == id);
  }

  @action
  void updateTask(Task task) {
    final index = tasks.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      tasks[index] = task;
    }
  }
}
