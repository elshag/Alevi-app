// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'timeline_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$TimelineStore on _TimelineStore, Store {
  Computed<int>? _$startHourComputed;

  @override
  int get startHour => (_$startHourComputed ??= Computed<int>(
    () => super.startHour,
    name: '_TimelineStore.startHour',
  )).value;
  Computed<int>? _$endHourComputed;

  @override
  int get endHour => (_$endHourComputed ??= Computed<int>(
    () => super.endHour,
    name: '_TimelineStore.endHour',
  )).value;
  Computed<bool>? _$isDraggingComputed;

  @override
  bool get isDragging => (_$isDraggingComputed ??= Computed<bool>(
    () => super.isDragging,
    name: '_TimelineStore.isDragging',
  )).value;

  late final _$draggedTaskIdAtom = Atom(
    name: '_TimelineStore.draggedTaskId',
    context: context,
  );

  @override
  String? get draggedTaskId {
    _$draggedTaskIdAtom.reportRead();
    return super.draggedTaskId;
  }

  @override
  set draggedTaskId(String? value) {
    _$draggedTaskIdAtom.reportWrite(value, super.draggedTaskId, () {
      super.draggedTaskId = value;
    });
  }

  late final _$dragOffsetAtom = Atom(
    name: '_TimelineStore.dragOffset',
    context: context,
  );

  @override
  double? get dragOffset {
    _$dragOffsetAtom.reportRead();
    return super.dragOffset;
  }

  @override
  set dragOffset(double? value) {
    _$dragOffsetAtom.reportWrite(value, super.dragOffset, () {
      super.dragOffset = value;
    });
  }

  late final _$lastDragTopAtom = Atom(
    name: '_TimelineStore.lastDragTop',
    context: context,
  );

  @override
  double? get lastDragTop {
    _$lastDragTopAtom.reportRead();
    return super.lastDragTop;
  }

  @override
  set lastDragTop(double? value) {
    _$lastDragTopAtom.reportWrite(value, super.lastDragTop, () {
      super.lastDragTop = value;
    });
  }

  late final _$initialDragYAtom = Atom(
    name: '_TimelineStore.initialDragY',
    context: context,
  );

  @override
  double? get initialDragY {
    _$initialDragYAtom.reportRead();
    return super.initialDragY;
  }

  @override
  set initialDragY(double? value) {
    _$initialDragYAtom.reportWrite(value, super.initialDragY, () {
      super.initialDragY = value;
    });
  }

  late final _$draggedTaskAtom = Atom(
    name: '_TimelineStore.draggedTask',
    context: context,
  );

  @override
  Task? get draggedTask {
    _$draggedTaskAtom.reportRead();
    return super.draggedTask;
  }

  @override
  set draggedTask(Task? value) {
    _$draggedTaskAtom.reportWrite(value, super.draggedTask, () {
      super.draggedTask = value;
    });
  }

  late final _$draggedDurationAtom = Atom(
    name: '_TimelineStore.draggedDuration',
    context: context,
  );

  @override
  int get draggedDuration {
    _$draggedDurationAtom.reportRead();
    return super.draggedDuration;
  }

  @override
  set draggedDuration(int value) {
    _$draggedDurationAtom.reportWrite(value, super.draggedDuration, () {
      super.draggedDuration = value;
    });
  }

  late final _$draggedColorHexAtom = Atom(
    name: '_TimelineStore.draggedColorHex',
    context: context,
  );

  @override
  String get draggedColorHex {
    _$draggedColorHexAtom.reportRead();
    return super.draggedColorHex;
  }

  @override
  set draggedColorHex(String value) {
    _$draggedColorHexAtom.reportWrite(value, super.draggedColorHex, () {
      super.draggedColorHex = value;
    });
  }

  late final _$hasMovedAtom = Atom(
    name: '_TimelineStore.hasMoved',
    context: context,
  );

  @override
  bool get hasMoved {
    _$hasMovedAtom.reportRead();
    return super.hasMoved;
  }

  @override
  set hasMoved(bool value) {
    _$hasMovedAtom.reportWrite(value, super.hasMoved, () {
      super.hasMoved = value;
    });
  }

  late final _$endDragAsyncAction = AsyncAction(
    '_TimelineStore.endDrag',
    context: context,
  );

  @override
  Future<void> endDrag({
    required double finalTop,
    required DateTime? selectedDate,
  }) {
    return _$endDragAsyncAction.run(
      () => super.endDrag(finalTop: finalTop, selectedDate: selectedDate),
    );
  }

  late final _$_TimelineStoreActionController = ActionController(
    name: '_TimelineStore',
    context: context,
  );

  @override
  void startDrag({
    required String taskId,
    required double initialY,
    required Task task,
    required int duration,
    required String colorHex,
  }) {
    final _$actionInfo = _$_TimelineStoreActionController.startAction(
      name: '_TimelineStore.startDrag',
    );
    try {
      return super.startDrag(
        taskId: taskId,
        initialY: initialY,
        task: task,
        duration: duration,
        colorHex: colorHex,
      );
    } finally {
      _$_TimelineStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void updateDrag(double offset) {
    final _$actionInfo = _$_TimelineStoreActionController.startAction(
      name: '_TimelineStore.updateDrag',
    );
    try {
      return super.updateDrag(offset);
    } finally {
      _$_TimelineStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void updateLastDragTop(double top) {
    final _$actionInfo = _$_TimelineStoreActionController.startAction(
      name: '_TimelineStore.updateLastDragTop',
    );
    try {
      return super.updateLastDragTop(top);
    } finally {
      _$_TimelineStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void cancelDrag() {
    final _$actionInfo = _$_TimelineStoreActionController.startAction(
      name: '_TimelineStore.cancelDrag',
    );
    try {
      return super.cancelDrag();
    } finally {
      _$_TimelineStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
draggedTaskId: ${draggedTaskId},
dragOffset: ${dragOffset},
lastDragTop: ${lastDragTop},
initialDragY: ${initialDragY},
draggedTask: ${draggedTask},
draggedDuration: ${draggedDuration},
draggedColorHex: ${draggedColorHex},
hasMoved: ${hasMoved},
startHour: ${startHour},
endHour: ${endHour},
isDragging: ${isDragging}
    ''';
  }
}
