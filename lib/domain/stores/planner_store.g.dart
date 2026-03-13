// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'planner_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$PlannerStore on _PlannerStore, Store {
  Computed<List<DateTime>>? _$selectedRangeDaysComputed;

  @override
  List<DateTime> get selectedRangeDays =>
      (_$selectedRangeDaysComputed ??= Computed<List<DateTime>>(
        () => super.selectedRangeDays,
        name: '_PlannerStore.selectedRangeDays',
      )).value;
  Computed<bool>? _$hasRangeComputed;

  @override
  bool get hasRange => (_$hasRangeComputed ??= Computed<bool>(
    () => super.hasRange,
    name: '_PlannerStore.hasRange',
  )).value;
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

  late final _$rangeStartAtom = Atom(
    name: '_PlannerStore.rangeStart',
    context: context,
  );

  @override
  DateTime? get rangeStart {
    _$rangeStartAtom.reportRead();
    return super.rangeStart;
  }

  @override
  set rangeStart(DateTime? value) {
    _$rangeStartAtom.reportWrite(value, super.rangeStart, () {
      super.rangeStart = value;
    });
  }

  late final _$rangeEndAtom = Atom(
    name: '_PlannerStore.rangeEnd',
    context: context,
  );

  @override
  DateTime? get rangeEnd {
    _$rangeEndAtom.reportRead();
    return super.rangeEnd;
  }

  @override
  set rangeEnd(DateTime? value) {
    _$rangeEndAtom.reportWrite(value, super.rangeEnd, () {
      super.rangeEnd = value;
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

  late final _$plannedByDateAtom = Atom(
    name: '_PlannerStore.plannedByDate',
    context: context,
  );

  @override
  ObservableMap<DateTime, ObservableList<SchedulePeriod>> get plannedByDate {
    _$plannedByDateAtom.reportRead();
    return super.plannedByDate;
  }

  @override
  set plannedByDate(
    ObservableMap<DateTime, ObservableList<SchedulePeriod>> value,
  ) {
    _$plannedByDateAtom.reportWrite(value, super.plannedByDate, () {
      super.plannedByDate = value;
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

  late final _$createDraftPlanForTodayAsyncAction = AsyncAction(
    '_PlannerStore.createDraftPlanForToday',
    context: context,
  );

  @override
  Future<DraftPlan> createDraftPlanForToday({
    required AuthStore authStore,
    required AiPlanningService aiPlanningService,
  }) {
    return _$createDraftPlanForTodayAsyncAction.run(
      () => super.createDraftPlanForToday(
        authStore: authStore,
        aiPlanningService: aiPlanningService,
      ),
    );
  }

  late final _$createMultiDayDraftPlanAsyncAction = AsyncAction(
    '_PlannerStore.createMultiDayDraftPlan',
    context: context,
  );

  @override
  Future<MultiDayDraftPlan> createMultiDayDraftPlan({
    required AuthStore authStore,
    required AiPlanningService aiPlanningService,
  }) {
    return _$createMultiDayDraftPlanAsyncAction.run(
      () => super.createMultiDayDraftPlan(
        authStore: authStore,
        aiPlanningService: aiPlanningService,
      ),
    );
  }

  late final _$applyDraftPlanAsyncAction = AsyncAction(
    '_PlannerStore.applyDraftPlan',
    context: context,
  );

  @override
  Future<void> applyDraftPlan(DraftPlan draftPlan) {
    return _$applyDraftPlanAsyncAction.run(
      () => super.applyDraftPlan(draftPlan),
    );
  }

  late final _$applyMultiDayDraftPlanAsyncAction = AsyncAction(
    '_PlannerStore.applyMultiDayDraftPlan',
    context: context,
  );

  @override
  Future<void> applyMultiDayDraftPlan(MultiDayDraftPlan multiDayPlan) {
    return _$applyMultiDayDraftPlanAsyncAction.run(
      () => super.applyMultiDayDraftPlan(multiDayPlan),
    );
  }

  late final _$scheduleTaskAsyncAction = AsyncAction(
    '_PlannerStore.scheduleTask',
    context: context,
  );

  @override
  Future<void> scheduleTask(Task task, int hour) {
    return _$scheduleTaskAsyncAction.run(() => super.scheduleTask(task, hour));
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
  void handleDateTap(DateTime date) {
    final _$actionInfo = _$_PlannerStoreActionController.startAction(
      name: '_PlannerStore.handleDateTap',
    );
    try {
      return super.handleDateTap(date);
    } finally {
      _$_PlannerStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void clearRange() {
    final _$actionInfo = _$_PlannerStoreActionController.startAction(
      name: '_PlannerStore.clearRange',
    );
    try {
      return super.clearRange();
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
  void setPlannedTasksForDate(
    DateTime date,
    Map<String, PlannedBlock> taskBlocks,
  ) {
    final _$actionInfo = _$_PlannerStoreActionController.startAction(
      name: '_PlannerStore.setPlannedTasksForDate',
    );
    try {
      return super.setPlannedTasksForDate(date, taskBlocks);
    } finally {
      _$_PlannerStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
selectedDate: ${selectedDate},
rangeStart: ${rangeStart},
rangeEnd: ${rangeEnd},
schedule: ${schedule},
plannedByDate: ${plannedByDate},
isLoading: ${isLoading},
selectedRangeDays: ${selectedRangeDays},
hasRange: ${hasRange},
unplannedTasks: ${unplannedTasks},
hasUnplannedTasks: ${hasUnplannedTasks}
    ''';
  }
}
