// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$TaskStore on _TaskStore, Store {
  Computed<int>? _$completedCountComputed;

  @override
  int get completedCount => (_$completedCountComputed ??= Computed<int>(
    () => super.completedCount,
    name: '_TaskStore.completedCount',
  )).value;
  Computed<List<Task>>? _$todayTasksForProgressComputed;

  @override
  List<Task> get todayTasksForProgress =>
      (_$todayTasksForProgressComputed ??= Computed<List<Task>>(
        () => super.todayTasksForProgress,
        name: '_TaskStore.todayTasksForProgress',
      )).value;
  Computed<int>? _$todayCompletedCountComputed;

  @override
  int get todayCompletedCount =>
      (_$todayCompletedCountComputed ??= Computed<int>(
        () => super.todayCompletedCount,
        name: '_TaskStore.todayCompletedCount',
      )).value;
  Computed<double>? _$progressComputed;

  @override
  double get progress => (_$progressComputed ??= Computed<double>(
    () => super.progress,
    name: '_TaskStore.progress',
  )).value;
  Computed<List<Task>>? _$unplannedTasksComputed;

  @override
  List<Task> get unplannedTasks =>
      (_$unplannedTasksComputed ??= Computed<List<Task>>(
        () => super.unplannedTasks,
        name: '_TaskStore.unplannedTasks',
      )).value;
  Computed<List<Task>>? _$plannedTasksComputed;

  @override
  List<Task> get plannedTasks =>
      (_$plannedTasksComputed ??= Computed<List<Task>>(
        () => super.plannedTasks,
        name: '_TaskStore.plannedTasks',
      )).value;
  Computed<List<Task>>? _$tasksForHomeComputed;

  @override
  List<Task> get tasksForHome =>
      (_$tasksForHomeComputed ??= Computed<List<Task>>(
        () => super.tasksForHome,
        name: '_TaskStore.tasksForHome',
      )).value;
  Computed<List<Task>>? _$tasksByMorningComputed;

  @override
  List<Task> get tasksByMorning =>
      (_$tasksByMorningComputed ??= Computed<List<Task>>(
        () => super.tasksByMorning,
        name: '_TaskStore.tasksByMorning',
      )).value;
  Computed<List<Task>>? _$tasksByAfternoonComputed;

  @override
  List<Task> get tasksByAfternoon =>
      (_$tasksByAfternoonComputed ??= Computed<List<Task>>(
        () => super.tasksByAfternoon,
        name: '_TaskStore.tasksByAfternoon',
      )).value;
  Computed<List<Task>>? _$tasksByEveningComputed;

  @override
  List<Task> get tasksByEvening =>
      (_$tasksByEveningComputed ??= Computed<List<Task>>(
        () => super.tasksByEvening,
        name: '_TaskStore.tasksByEvening',
      )).value;
  Computed<List<Task>>? _$todayTasksComputed;

  @override
  List<Task> get todayTasks => (_$todayTasksComputed ??= Computed<List<Task>>(
    () => super.todayTasks,
    name: '_TaskStore.todayTasks',
  )).value;
  Computed<List<Task>>? _$todayActivePlannedTasksComputed;

  @override
  List<Task> get todayActivePlannedTasks =>
      (_$todayActivePlannedTasksComputed ??= Computed<List<Task>>(
        () => super.todayActivePlannedTasks,
        name: '_TaskStore.todayActivePlannedTasks',
      )).value;
  Computed<List<Task>>? _$unfinishedPreviousDayTasksComputed;

  @override
  List<Task> get unfinishedPreviousDayTasks =>
      (_$unfinishedPreviousDayTasksComputed ??= Computed<List<Task>>(
        () => super.unfinishedPreviousDayTasks,
        name: '_TaskStore.unfinishedPreviousDayTasks',
      )).value;

  late final _$tasksAtom = Atom(name: '_TaskStore.tasks', context: context);

  @override
  ObservableList<Task> get tasks {
    _$tasksAtom.reportRead();
    return super.tasks;
  }

  @override
  set tasks(ObservableList<Task> value) {
    _$tasksAtom.reportWrite(value, super.tasks, () {
      super.tasks = value;
    });
  }

  late final _$isLoadingAtom = Atom(
    name: '_TaskStore.isLoading',
    context: context,
  );

  @override
  bool get isLoading {
    _$isLoadingAtom.reportRead();
    return super.isLoading;
  }

  @override
  set isLoading(bool value) {
    _$isLoadingAtom.reportWrite(value, super.isLoading, () {
      super.isLoading = value;
    });
  }

  late final _$errorMessageAtom = Atom(
    name: '_TaskStore.errorMessage',
    context: context,
  );

  @override
  String? get errorMessage {
    _$errorMessageAtom.reportRead();
    return super.errorMessage;
  }

  @override
  set errorMessage(String? value) {
    _$errorMessageAtom.reportWrite(value, super.errorMessage, () {
      super.errorMessage = value;
    });
  }

  late final _$completeTaskAsyncAction = AsyncAction(
    '_TaskStore.completeTask',
    context: context,
  );

  @override
  Future<void> completeTask(String id) {
    return _$completeTaskAsyncAction.run(() => super.completeTask(id));
  }

  late final _$startTaskAsyncAction = AsyncAction(
    '_TaskStore.startTask',
    context: context,
  );

  @override
  Future<bool> startTask(String id) {
    return _$startTaskAsyncAction.run(() => super.startTask(id));
  }

  late final _$addTaskAsyncAction = AsyncAction(
    '_TaskStore.addTask',
    context: context,
  );

  @override
  Future<void> addTask(Task task) {
    return _$addTaskAsyncAction.run(() => super.addTask(task));
  }

  late final _$removeTaskAsyncAction = AsyncAction(
    '_TaskStore.removeTask',
    context: context,
  );

  @override
  Future<void> removeTask(String id) {
    return _$removeTaskAsyncAction.run(() => super.removeTask(id));
  }

  late final _$updateTaskAsyncAction = AsyncAction(
    '_TaskStore.updateTask',
    context: context,
  );

  @override
  Future<void> updateTask(Task task) {
    return _$updateTaskAsyncAction.run(() => super.updateTask(task));
  }

  late final _$moveTasksOutsideDayRangeToNextDayAsyncAction = AsyncAction(
    '_TaskStore.moveTasksOutsideDayRangeToNextDay',
    context: context,
  );

  @override
  Future<int> moveTasksOutsideDayRangeToNextDay(
    int startMinutes,
    int endMinutes,
  ) {
    return _$moveTasksOutsideDayRangeToNextDayAsyncAction.run(
      () => super.moveTasksOutsideDayRangeToNextDay(startMinutes, endMinutes),
    );
  }

  late final _$extendTaskTimeAsyncAction = AsyncAction(
    '_TaskStore.extendTaskTime',
    context: context,
  );

  @override
  Future<void> extendTaskTime(String id, int minutes) {
    return _$extendTaskTimeAsyncAction.run(
      () => super.extendTaskTime(id, minutes),
    );
  }

  late final _$markPartialProgressAsyncAction = AsyncAction(
    '_TaskStore.markPartialProgress',
    context: context,
  );

  @override
  Future<void> markPartialProgress(String id) {
    return _$markPartialProgressAsyncAction.run(
      () => super.markPartialProgress(id),
    );
  }

  late final _$planTaskAsyncAction = AsyncAction(
    '_TaskStore.planTask',
    context: context,
  );

  @override
  Future<void> planTask(String id, PlannedBlock plannedBlock, {int? estimate}) {
    return _$planTaskAsyncAction.run(
      () => super.planTask(id, plannedBlock, estimate: estimate),
    );
  }

  late final _$planTaskForTodayAsyncAction = AsyncAction(
    '_TaskStore.planTaskForToday',
    context: context,
  );

  @override
  Future<void> planTaskForToday(String id, PlannedBlock plannedBlock) {
    return _$planTaskForTodayAsyncAction.run(
      () => super.planTaskForToday(id, plannedBlock),
    );
  }

  late final _$planTaskForTodayUsingCurrentTimeBlockAsyncAction = AsyncAction(
    '_TaskStore.planTaskForTodayUsingCurrentTimeBlock',
    context: context,
  );

  @override
  Future<void> planTaskForTodayUsingCurrentTimeBlock(String id) {
    return _$planTaskForTodayUsingCurrentTimeBlockAsyncAction.run(
      () => super.planTaskForTodayUsingCurrentTimeBlock(id),
    );
  }

  late final _$unplanTaskAsyncAction = AsyncAction(
    '_TaskStore.unplanTask',
    context: context,
  );

  @override
  Future<void> unplanTask(String id) {
    return _$unplanTaskAsyncAction.run(() => super.unplanTask(id));
  }

  late final _$updateTaskEstimateAsyncAction = AsyncAction(
    '_TaskStore.updateTaskEstimate',
    context: context,
  );

  @override
  Future<void> updateTaskEstimate(String id, int? estimate) {
    return _$updateTaskEstimateAsyncAction.run(
      () => super.updateTaskEstimate(id, estimate),
    );
  }

  late final _$updateTaskPriorityAsyncAction = AsyncAction(
    '_TaskStore.updateTaskPriority',
    context: context,
  );

  @override
  Future<void> updateTaskPriority(String id, String priority) {
    return _$updateTaskPriorityAsyncAction.run(
      () => super.updateTaskPriority(id, priority),
    );
  }

  late final _$applyAiPlanAsyncAction = AsyncAction(
    '_TaskStore.applyAiPlan',
    context: context,
  );

  @override
  Future<void> applyAiPlan(Map<String, PlannedBlock> taskBlocks) {
    return _$applyAiPlanAsyncAction.run(() => super.applyAiPlan(taskBlocks));
  }

  late final _$handleNotificationActionAsyncAction = AsyncAction(
    '_TaskStore.handleNotificationAction',
    context: context,
  );

  @override
  Future<void> handleNotificationAction(String taskId, String actionId) {
    return _$handleNotificationActionAsyncAction.run(
      () => super.handleNotificationAction(taskId, actionId),
    );
  }

  @override
  String toString() {
    return '''
tasks: ${tasks},
isLoading: ${isLoading},
errorMessage: ${errorMessage},
completedCount: ${completedCount},
todayTasksForProgress: ${todayTasksForProgress},
todayCompletedCount: ${todayCompletedCount},
progress: ${progress},
unplannedTasks: ${unplannedTasks},
plannedTasks: ${plannedTasks},
tasksForHome: ${tasksForHome},
tasksByMorning: ${tasksByMorning},
tasksByAfternoon: ${tasksByAfternoon},
tasksByEvening: ${tasksByEvening},
todayTasks: ${todayTasks},
todayActivePlannedTasks: ${todayActivePlannedTasks},
unfinishedPreviousDayTasks: ${unfinishedPreviousDayTasks}
    ''';
  }
}
