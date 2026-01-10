// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'active_hours_card_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$ActiveHoursCardStore on _ActiveHoursCardStore, Store {
  late final _$showCardAtom = Atom(
    name: '_ActiveHoursCardStore.showCard',
    context: context,
  );

  @override
  bool get showCard {
    _$showCardAtom.reportRead();
    return super.showCard;
  }

  @override
  set showCard(bool value) {
    _$showCardAtom.reportWrite(value, super.showCard, () {
      super.showCard = value;
    });
  }

  late final _$isCheckingVisibilityAtom = Atom(
    name: '_ActiveHoursCardStore.isCheckingVisibility',
    context: context,
  );

  @override
  bool get isCheckingVisibility {
    _$isCheckingVisibilityAtom.reportRead();
    return super.isCheckingVisibility;
  }

  @override
  set isCheckingVisibility(bool value) {
    _$isCheckingVisibilityAtom.reportWrite(
      value,
      super.isCheckingVisibility,
      () {
        super.isCheckingVisibility = value;
      },
    );
  }

  late final _$shouldRecheckAtom = Atom(
    name: '_ActiveHoursCardStore.shouldRecheck',
    context: context,
  );

  @override
  bool get shouldRecheck {
    _$shouldRecheckAtom.reportRead();
    return super.shouldRecheck;
  }

  @override
  set shouldRecheck(bool value) {
    _$shouldRecheckAtom.reportWrite(value, super.shouldRecheck, () {
      super.shouldRecheck = value;
    });
  }

  late final _$_ActiveHoursCardStoreActionController = ActionController(
    name: '_ActiveHoursCardStore',
    context: context,
  );

  @override
  void setShowCard(bool value) {
    final _$actionInfo = _$_ActiveHoursCardStoreActionController.startAction(
      name: '_ActiveHoursCardStore.setShowCard',
    );
    try {
      return super.setShowCard(value);
    } finally {
      _$_ActiveHoursCardStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setIsCheckingVisibility(bool value) {
    final _$actionInfo = _$_ActiveHoursCardStoreActionController.startAction(
      name: '_ActiveHoursCardStore.setIsCheckingVisibility',
    );
    try {
      return super.setIsCheckingVisibility(value);
    } finally {
      _$_ActiveHoursCardStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setShouldRecheck(bool value) {
    final _$actionInfo = _$_ActiveHoursCardStoreActionController.startAction(
      name: '_ActiveHoursCardStore.setShouldRecheck',
    );
    try {
      return super.setShouldRecheck(value);
    } finally {
      _$_ActiveHoursCardStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void updateVisibility({
    required bool hasDismissed,
    required bool hasDayRangeConfigured,
  }) {
    final _$actionInfo = _$_ActiveHoursCardStoreActionController.startAction(
      name: '_ActiveHoursCardStore.updateVisibility',
    );
    try {
      return super.updateVisibility(
        hasDismissed: hasDismissed,
        hasDayRangeConfigured: hasDayRangeConfigured,
      );
    } finally {
      _$_ActiveHoursCardStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void dismiss() {
    final _$actionInfo = _$_ActiveHoursCardStoreActionController.startAction(
      name: '_ActiveHoursCardStore.dismiss',
    );
    try {
      return super.dismiss();
    } finally {
      _$_ActiveHoursCardStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void reset() {
    final _$actionInfo = _$_ActiveHoursCardStoreActionController.startAction(
      name: '_ActiveHoursCardStore.reset',
    );
    try {
      return super.reset();
    } finally {
      _$_ActiveHoursCardStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
showCard: ${showCard},
isCheckingVisibility: ${isCheckingVisibility},
shouldRecheck: ${shouldRecheck}
    ''';
  }
}
