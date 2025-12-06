// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'planner_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$PlannerStore on _PlannerStore, Store {
  late final _$selectedDateAtom = Atom(
    name: '_PlannerStore.selectedDate',
    context: context,
  );

  @override
  int get selectedDate {
    _$selectedDateAtom.reportRead();
    return super.selectedDate;
  }

  @override
  set selectedDate(int value) {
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

  late final _$_PlannerStoreActionController = ActionController(
    name: '_PlannerStore',
    context: context,
  );

  @override
  void setSelectedDate(int date) {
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
  String toString() {
    return '''
selectedDate: ${selectedDate},
schedule: ${schedule}
    ''';
  }
}
