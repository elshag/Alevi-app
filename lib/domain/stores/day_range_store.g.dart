// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'day_range_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$DayRangeStore on _DayRangeStore, Store {
  late final _$startTimeAtom = Atom(
    name: '_DayRangeStore.startTime',
    context: context,
  );

  @override
  TimeOfDay get startTime {
    _$startTimeAtom.reportRead();
    return super.startTime;
  }

  @override
  set startTime(TimeOfDay value) {
    _$startTimeAtom.reportWrite(value, super.startTime, () {
      super.startTime = value;
    });
  }

  late final _$endTimeAtom = Atom(
    name: '_DayRangeStore.endTime',
    context: context,
  );

  @override
  TimeOfDay get endTime {
    _$endTimeAtom.reportRead();
    return super.endTime;
  }

  @override
  set endTime(TimeOfDay value) {
    _$endTimeAtom.reportWrite(value, super.endTime, () {
      super.endTime = value;
    });
  }

  late final _$dailyEstimateAtom = Atom(
    name: '_DayRangeStore.dailyEstimate',
    context: context,
  );

  @override
  int get dailyEstimate {
    _$dailyEstimateAtom.reportRead();
    return super.dailyEstimate;
  }

  @override
  set dailyEstimate(int value) {
    _$dailyEstimateAtom.reportWrite(value, super.dailyEstimate, () {
      super.dailyEstimate = value;
    });
  }

  late final _$isLoadingAtom = Atom(
    name: '_DayRangeStore.isLoading',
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
    name: '_DayRangeStore.errorMessage',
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

  late final _$saveDayRangeAsyncAction = AsyncAction(
    '_DayRangeStore.saveDayRange',
    context: context,
  );

  @override
  Future<bool> saveDayRange() {
    return _$saveDayRangeAsyncAction.run(() => super.saveDayRange());
  }

  late final _$_DayRangeStoreActionController = ActionController(
    name: '_DayRangeStore',
    context: context,
  );

  @override
  void resetFromUser() {
    final _$actionInfo = _$_DayRangeStoreActionController.startAction(
      name: '_DayRangeStore.resetFromUser',
    );
    try {
      return super.resetFromUser();
    } finally {
      _$_DayRangeStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setStartTime(TimeOfDay time) {
    final _$actionInfo = _$_DayRangeStoreActionController.startAction(
      name: '_DayRangeStore.setStartTime',
    );
    try {
      return super.setStartTime(time);
    } finally {
      _$_DayRangeStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setEndTime(TimeOfDay time) {
    final _$actionInfo = _$_DayRangeStoreActionController.startAction(
      name: '_DayRangeStore.setEndTime',
    );
    try {
      return super.setEndTime(time);
    } finally {
      _$_DayRangeStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setDailyEstimate(int estimate) {
    final _$actionInfo = _$_DayRangeStoreActionController.startAction(
      name: '_DayRangeStore.setDailyEstimate',
    );
    try {
      return super.setDailyEstimate(estimate);
    } finally {
      _$_DayRangeStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
startTime: ${startTime},
endTime: ${endTime},
dailyEstimate: ${dailyEstimate},
isLoading: ${isLoading},
errorMessage: ${errorMessage}
    ''';
  }
}
