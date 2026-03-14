// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_task_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$AddTaskStore on _AddTaskStore, Store {
  Computed<bool>? _$canSubmitComputed;

  @override
  bool get canSubmit => (_$canSubmitComputed ??= Computed<bool>(
    () => super.canSubmit,
    name: '_AddTaskStore.canSubmit',
  )).value;
  Computed<int?>? _$estimateComputed;

  @override
  int? get estimate => (_$estimateComputed ??= Computed<int?>(
    () => super.estimate,
    name: '_AddTaskStore.estimate',
  )).value;
  Computed<bool>? _$isEstimateTooSmallComputed;

  @override
  bool get isEstimateTooSmall =>
      (_$isEstimateTooSmallComputed ??= Computed<bool>(
        () => super.isEstimateTooSmall,
        name: '_AddTaskStore.isEstimateTooSmall',
      )).value;

  late final _$titleAtom = Atom(name: '_AddTaskStore.title', context: context);

  @override
  String get title {
    _$titleAtom.reportRead();
    return super.title;
  }

  @override
  set title(String value) {
    _$titleAtom.reportWrite(value, super.title, () {
      super.title = value;
    });
  }

  late final _$descriptionAtom = Atom(
    name: '_AddTaskStore.description',
    context: context,
  );

  @override
  String get description {
    _$descriptionAtom.reportRead();
    return super.description;
  }

  @override
  set description(String value) {
    _$descriptionAtom.reportWrite(value, super.description, () {
      super.description = value;
    });
  }

  late final _$timeEstimateTextAtom = Atom(
    name: '_AddTaskStore.timeEstimateText',
    context: context,
  );

  @override
  String get timeEstimateText {
    _$timeEstimateTextAtom.reportRead();
    return super.timeEstimateText;
  }

  @override
  set timeEstimateText(String value) {
    _$timeEstimateTextAtom.reportWrite(value, super.timeEstimateText, () {
      super.timeEstimateText = value;
    });
  }

  late final _$priorityAtom = Atom(
    name: '_AddTaskStore.priority',
    context: context,
  );

  @override
  String get priority {
    _$priorityAtom.reportRead();
    return super.priority;
  }

  @override
  set priority(String value) {
    _$priorityAtom.reportWrite(value, super.priority, () {
      super.priority = value;
    });
  }

  late final _$reminderAtom = Atom(
    name: '_AddTaskStore.reminder',
    context: context,
  );

  @override
  DateTime? get reminder {
    _$reminderAtom.reportRead();
    return super.reminder;
  }

  @override
  set reminder(DateTime? value) {
    _$reminderAtom.reportWrite(value, super.reminder, () {
      super.reminder = value;
    });
  }

  late final _$submitAsyncAction = AsyncAction(
    '_AddTaskStore.submit',
    context: context,
  );

  @override
  Future<AddTaskSubmissionResult> submit({
    DateTime? prefillDate,
    int? prefillHour,
  }) {
    return _$submitAsyncAction.run(
      () => super.submit(prefillDate: prefillDate, prefillHour: prefillHour),
    );
  }

  late final _$_AddTaskStoreActionController = ActionController(
    name: '_AddTaskStore',
    context: context,
  );

  @override
  void setTitle(String value) {
    final _$actionInfo = _$_AddTaskStoreActionController.startAction(
      name: '_AddTaskStore.setTitle',
    );
    try {
      return super.setTitle(value);
    } finally {
      _$_AddTaskStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setDescription(String value) {
    final _$actionInfo = _$_AddTaskStoreActionController.startAction(
      name: '_AddTaskStore.setDescription',
    );
    try {
      return super.setDescription(value);
    } finally {
      _$_AddTaskStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setTimeEstimateText(String value) {
    final _$actionInfo = _$_AddTaskStoreActionController.startAction(
      name: '_AddTaskStore.setTimeEstimateText',
    );
    try {
      return super.setTimeEstimateText(value);
    } finally {
      _$_AddTaskStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setPriority(String value) {
    final _$actionInfo = _$_AddTaskStoreActionController.startAction(
      name: '_AddTaskStore.setPriority',
    );
    try {
      return super.setPriority(value);
    } finally {
      _$_AddTaskStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setReminder(DateTime? value) {
    final _$actionInfo = _$_AddTaskStoreActionController.startAction(
      name: '_AddTaskStore.setReminder',
    );
    try {
      return super.setReminder(value);
    } finally {
      _$_AddTaskStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void reset() {
    final _$actionInfo = _$_AddTaskStoreActionController.startAction(
      name: '_AddTaskStore.reset',
    );
    try {
      return super.reset();
    } finally {
      _$_AddTaskStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
title: ${title},
description: ${description},
timeEstimateText: ${timeEstimateText},
priority: ${priority},
reminder: ${reminder},
canSubmit: ${canSubmit},
estimate: ${estimate},
isEstimateTooSmall: ${isEstimateTooSmall}
    ''';
  }
}
