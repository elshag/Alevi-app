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
  Computed<double>? _$progressComputed;

  @override
  double get progress => (_$progressComputed ??= Computed<double>(
    () => super.progress,
    name: '_TaskStore.progress',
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

  late final _$toggleTaskAsyncAction = AsyncAction(
    '_TaskStore.toggleTask',
    context: context,
  );

  @override
  Future<void> toggleTask(String id) {
    return _$toggleTaskAsyncAction.run(() => super.toggleTask(id));
  }

  late final _$startTaskAsyncAction = AsyncAction(
    '_TaskStore.startTask',
    context: context,
  );

  @override
  Future<void> startTask(String id) {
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
progress: ${progress}
    ''';
  }
}
