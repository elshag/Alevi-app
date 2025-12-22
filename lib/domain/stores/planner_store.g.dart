// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'planner_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$PlannerStore on _PlannerStore, Store {
  Computed<List<Task>>? _$unplannedTasksComputed;

  @override
  List<Task> get unplannedTasks =>
      (_$unplannedTasksComputed ??= Computed<List<Task>>(
        () => super.unplannedTasks,
        name: '_PlannerStore.unplannedTasks',
      )).value;
  Computed<bool>? _$hasUnplannedTasksComputed;

  @override
  bool get hasUnplannedTasks => (_$hasUnplannedTasksComputed ??= Computed<bool>(
    () => super.hasUnplannedTasks,
    name: '_PlannerStore.hasUnplannedTasks',
  )).value;

  late final _$selectedDateAtom = Atom(
    name: '_PlannerStore.selectedDate',
    context: context,
  );

  @override
  DateTime get selectedDate {
    _$selectedDateAtom.reportRead();
    return super.selectedDate;
  }

  @override
  set selectedDate(DateTime value) {
    _$selectedDateAtom.reportWrite(value, super.selectedDate, () {
      super.selectedDate = value;
    });
  }

  late final _$scheduleAtom = Atom(
    name: '_PlannerStore.schedule',
    context: context,
  );

  @override
  ObservableList<SchedulePeriod> get schedule {
    _$scheduleAtom.reportRead();
    return super.schedule;
  }

  @override
  set schedule(ObservableList<SchedulePeriod> value) {
    _$scheduleAtom.reportWrite(value, super.schedule, () {
      super.schedule = value;
    });
  }

  late final _$isLoadingAtom = Atom(
    name: '_PlannerStore.isLoading',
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

  late final _$_PlannerStoreActionController = ActionController(
    name: '_PlannerStore',
    context: context,
  );

  @override
  void setSelectedDate(DateTime date) {
    final _$actionInfo = _$_PlannerStoreActionController.startAction(
      name: '_PlannerStore.setSelectedDate',
    );
    try {
      return super.setSelectedDate(date);
    } finally {
      _$_PlannerStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void _updateSchedule() {
    final _$actionInfo = _$_PlannerStoreActionController.startAction(
      name: '_PlannerStore._updateSchedule',
    );
    try {
      return super._updateSchedule();
    } finally {
      _$_PlannerStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
selectedDate: ${selectedDate},
schedule: ${schedule},
isLoading: ${isLoading},
unplannedTasks: ${unplannedTasks},
hasUnplannedTasks: ${hasUnplannedTasks}
    ''';
  }
}
