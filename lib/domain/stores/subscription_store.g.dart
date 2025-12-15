// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$SubscriptionStore on _SubscriptionStore, Store {
  late final _$isSubscribedAtom = Atom(
    name: '_SubscriptionStore.isSubscribed',
    context: context,
  );

  @override
  bool get isSubscribed {
    _$isSubscribedAtom.reportRead();
    return super.isSubscribed;
  }

  @override
  set isSubscribed(bool value) {
    _$isSubscribedAtom.reportWrite(value, super.isSubscribed, () {
      super.isSubscribed = value;
    });
  }

  late final _$subscriptionTypeAtom = Atom(
    name: '_SubscriptionStore.subscriptionType',
    context: context,
  );

  @override
  String? get subscriptionType {
    _$subscriptionTypeAtom.reportRead();
    return super.subscriptionType;
  }

  @override
  set subscriptionType(String? value) {
    _$subscriptionTypeAtom.reportWrite(value, super.subscriptionType, () {
      super.subscriptionType = value;
    });
  }

  late final _$isLoadingAtom = Atom(
    name: '_SubscriptionStore.isLoading',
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
    name: '_SubscriptionStore.errorMessage',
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

  late final _$focusSessionsCountAtom = Atom(
    name: '_SubscriptionStore.focusSessionsCount',
    context: context,
  );

  @override
  int get focusSessionsCount {
    _$focusSessionsCountAtom.reportRead();
    return super.focusSessionsCount;
  }

  @override
  set focusSessionsCount(int value) {
    _$focusSessionsCountAtom.reportWrite(value, super.focusSessionsCount, () {
      super.focusSessionsCount = value;
    });
  }

  late final _$hasSeenPaywallAtom = Atom(
    name: '_SubscriptionStore.hasSeenPaywall',
    context: context,
  );

  @override
  bool get hasSeenPaywall {
    _$hasSeenPaywallAtom.reportRead();
    return super.hasSeenPaywall;
  }

  @override
  set hasSeenPaywall(bool value) {
    _$hasSeenPaywallAtom.reportWrite(value, super.hasSeenPaywall, () {
      super.hasSeenPaywall = value;
    });
  }

  late final _$checkSubscriptionStatusAsyncAction = AsyncAction(
    '_SubscriptionStore.checkSubscriptionStatus',
    context: context,
  );

  @override
  Future<void> checkSubscriptionStatus() {
    return _$checkSubscriptionStatusAsyncAction.run(
      () => super.checkSubscriptionStatus(),
    );
  }

  late final _$purchaseSubscriptionAsyncAction = AsyncAction(
    '_SubscriptionStore.purchaseSubscription',
    context: context,
  );

  @override
  Future<void> purchaseSubscription(String type) {
    return _$purchaseSubscriptionAsyncAction.run(
      () => super.purchaseSubscription(type),
    );
  }

  late final _$_SubscriptionStoreActionController = ActionController(
    name: '_SubscriptionStore',
    context: context,
  );

  @override
  void incrementFocusSessions() {
    final _$actionInfo = _$_SubscriptionStoreActionController.startAction(
      name: '_SubscriptionStore.incrementFocusSessions',
    );
    try {
      return super.incrementFocusSessions();
    } finally {
      _$_SubscriptionStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void markPaywallSeen() {
    final _$actionInfo = _$_SubscriptionStoreActionController.startAction(
      name: '_SubscriptionStore.markPaywallSeen',
    );
    try {
      return super.markPaywallSeen();
    } finally {
      _$_SubscriptionStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  bool shouldShowPaywall({
    required bool hasClickedWhatsNext,
    required bool hasTriedAiPlanner,
    required bool hasSeenWeeklyReport,
  }) {
    final _$actionInfo = _$_SubscriptionStoreActionController.startAction(
      name: '_SubscriptionStore.shouldShowPaywall',
    );
    try {
      return super.shouldShowPaywall(
        hasClickedWhatsNext: hasClickedWhatsNext,
        hasTriedAiPlanner: hasTriedAiPlanner,
        hasSeenWeeklyReport: hasSeenWeeklyReport,
      );
    } finally {
      _$_SubscriptionStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
isSubscribed: ${isSubscribed},
subscriptionType: ${subscriptionType},
isLoading: ${isLoading},
errorMessage: ${errorMessage},
focusSessionsCount: ${focusSessionsCount},
hasSeenPaywall: ${hasSeenPaywall}
    ''';
  }
}
