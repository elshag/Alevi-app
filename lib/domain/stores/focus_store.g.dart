// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'focus_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$FocusStore on _FocusStore, Store {
  Computed<int>? _$minutesComputed;

  @override
  int get minutes => (_$minutesComputed ??= Computed<int>(
    () => super.minutes,
    name: '_FocusStore.minutes',
  )).value;
  Computed<int>? _$secondsComputed;

  @override
  int get seconds => (_$secondsComputed ??= Computed<int>(
    () => super.seconds,
    name: '_FocusStore.seconds',
  )).value;
  Computed<int>? _$totalDurationSecondsComputed;

  @override
  int get totalDurationSeconds =>
      (_$totalDurationSecondsComputed ??= Computed<int>(
        () => super.totalDurationSeconds,
        name: '_FocusStore.totalDurationSeconds',
      )).value;
  Computed<double>? _$progressComputed;

  @override
  double get progress => (_$progressComputed ??= Computed<double>(
    () => super.progress,
    name: '_FocusStore.progress',
  )).value;

  late final _$isRunningAtom = Atom(
    name: '_FocusStore.isRunning',
    context: context,
  );

  @override
  bool get isRunning {
    _$isRunningAtom.reportRead();
    return super.isRunning;
  }

  @override
  set isRunning(bool value) {
    _$isRunningAtom.reportWrite(value, super.isRunning, () {
      super.isRunning = value;
    });
  }

  late final _$timeLeftAtom = Atom(
    name: '_FocusStore.timeLeft',
    context: context,
  );

  @override
  int get timeLeft {
    _$timeLeftAtom.reportRead();
    return super.timeLeft;
  }

  @override
  set timeLeft(int value) {
    _$timeLeftAtom.reportWrite(value, super.timeLeft, () {
      super.timeLeft = value;
    });
  }

  late final _$modeAtom = Atom(name: '_FocusStore.mode', context: context);

  @override
  String get mode {
    _$modeAtom.reportRead();
    return super.mode;
  }

  @override
  set mode(String value) {
    _$modeAtom.reportWrite(value, super.mode, () {
      super.mode = value;
    });
  }

  late final _$focusDurationMinutesAtom = Atom(
    name: '_FocusStore.focusDurationMinutes',
    context: context,
  );

  @override
  int get focusDurationMinutes {
    _$focusDurationMinutesAtom.reportRead();
    return super.focusDurationMinutes;
  }

  @override
  set focusDurationMinutes(int value) {
    _$focusDurationMinutesAtom.reportWrite(
      value,
      super.focusDurationMinutes,
      () {
        super.focusDurationMinutes = value;
      },
    );
  }

  late final _$breakDurationMinutesAtom = Atom(
    name: '_FocusStore.breakDurationMinutes',
    context: context,
  );

  @override
  int get breakDurationMinutes {
    _$breakDurationMinutesAtom.reportRead();
    return super.breakDurationMinutes;
  }

  @override
  set breakDurationMinutes(int value) {
    _$breakDurationMinutesAtom.reportWrite(
      value,
      super.breakDurationMinutes,
      () {
        super.breakDurationMinutes = value;
      },
    );
  }

  late final _$focusIntentionAtom = Atom(
    name: '_FocusStore.focusIntention',
    context: context,
  );

  @override
  String? get focusIntention {
    _$focusIntentionAtom.reportRead();
    return super.focusIntention;
  }

  @override
  set focusIntention(String? value) {
    _$focusIntentionAtom.reportWrite(value, super.focusIntention, () {
      super.focusIntention = value;
    });
  }

  late final _$focusReflectionAtom = Atom(
    name: '_FocusStore.focusReflection',
    context: context,
  );

  @override
  String? get focusReflection {
    _$focusReflectionAtom.reportRead();
    return super.focusReflection;
  }

  @override
  set focusReflection(String? value) {
    _$focusReflectionAtom.reportWrite(value, super.focusReflection, () {
      super.focusReflection = value;
    });
  }

  late final _$restoreFromPersistenceAsyncAction = AsyncAction(
    '_FocusStore.restoreFromPersistence',
    context: context,
  );

  @override
  Future<void> restoreFromPersistence() {
    return _$restoreFromPersistenceAsyncAction.run(
      () => super.restoreFromPersistence(),
    );
  }

  late final _$_FocusStoreActionController = ActionController(
    name: '_FocusStore',
    context: context,
  );

  @override
  void setFocusDurationMinutes(int minutes) {
    final _$actionInfo = _$_FocusStoreActionController.startAction(
      name: '_FocusStore.setFocusDurationMinutes',
    );
    try {
      return super.setFocusDurationMinutes(minutes);
    } finally {
      _$_FocusStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setBreakDurationMinutes(int minutes) {
    final _$actionInfo = _$_FocusStoreActionController.startAction(
      name: '_FocusStore.setBreakDurationMinutes',
    );
    try {
      return super.setBreakDurationMinutes(minutes);
    } finally {
      _$_FocusStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void toggleTimer({String? intention}) {
    final _$actionInfo = _$_FocusStoreActionController.startAction(
      name: '_FocusStore.toggleTimer',
    );
    try {
      return super.toggleTimer(intention: intention);
    } finally {
      _$_FocusStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void resetTimer() {
    final _$actionInfo = _$_FocusStoreActionController.startAction(
      name: '_FocusStore.resetTimer',
    );
    try {
      return super.resetTimer();
    } finally {
      _$_FocusStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void switchMode(String newMode) {
    final _$actionInfo = _$_FocusStoreActionController.startAction(
      name: '_FocusStore.switchMode',
    );
    try {
      return super.switchMode(newMode);
    } finally {
      _$_FocusStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setFocusReflection(String reflection) {
    final _$actionInfo = _$_FocusStoreActionController.startAction(
      name: '_FocusStore.setFocusReflection',
    );
    try {
      return super.setFocusReflection(reflection);
    } finally {
      _$_FocusStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void onAppResumed() {
    final _$actionInfo = _$_FocusStoreActionController.startAction(
      name: '_FocusStore.onAppResumed',
    );
    try {
      return super.onAppResumed();
    } finally {
      _$_FocusStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
isRunning: ${isRunning},
timeLeft: ${timeLeft},
mode: ${mode},
focusDurationMinutes: ${focusDurationMinutes},
breakDurationMinutes: ${breakDurationMinutes},
focusIntention: ${focusIntention},
focusReflection: ${focusReflection},
minutes: ${minutes},
seconds: ${seconds},
totalDurationSeconds: ${totalDurationSeconds},
progress: ${progress}
    ''';
  }
}
