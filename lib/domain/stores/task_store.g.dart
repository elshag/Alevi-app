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

  late final _$_TaskStoreActionController = ActionController(
    name: '_TaskStore',
    context: context,
  );

  @override
  void toggleTask(int id) {
    final _$actionInfo = _$_TaskStoreActionController.startAction(
      name: '_TaskStore.toggleTask',
    );
    try {
      return super.toggleTask(id);
    } finally {
      _$_TaskStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addTask(Task task) {
    final _$actionInfo = _$_TaskStoreActionController.startAction(
      name: '_TaskStore.addTask',
    );
    try {
      return super.addTask(task);
    } finally {
      _$_TaskStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void removeTask(int id) {
    final _$actionInfo = _$_TaskStoreActionController.startAction(
      name: '_TaskStore.removeTask',
    );
    try {
      return super.removeTask(id);
    } finally {
      _$_TaskStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void updateTask(Task task) {
    final _$actionInfo = _$_TaskStoreActionController.startAction(
      name: '_TaskStore.updateTask',
    );
    try {
      return super.updateTask(task);
    } finally {
      _$_TaskStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
tasks: ${tasks},
completedCount: ${completedCount},
progress: ${progress}
    ''';
  }
}
