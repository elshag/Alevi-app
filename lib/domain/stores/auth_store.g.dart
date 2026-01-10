// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$AuthStore on _AuthStore, Store {
  Computed<bool>? _$isAuthenticatedComputed;

  @override
  bool get isAuthenticated => (_$isAuthenticatedComputed ??= Computed<bool>(
    () => super.isAuthenticated,
    name: '_AuthStore.isAuthenticated',
  )).value;
  Computed<bool>? _$hasDayRangeConfiguredComputed;

  @override
  bool get hasDayRangeConfigured =>
      (_$hasDayRangeConfiguredComputed ??= Computed<bool>(
        () => super.hasDayRangeConfigured,
        name: '_AuthStore.hasDayRangeConfigured',
      )).value;

  late final _$isReadyAtom = Atom(name: '_AuthStore.isReady', context: context);

  @override
  bool get isReady {
    _$isReadyAtom.reportRead();
    return super.isReady;
  }

  @override
  set isReady(bool value) {
    _$isReadyAtom.reportWrite(value, super.isReady, () {
      super.isReady = value;
    });
  }

  late final _$authAtom = Atom(name: '_AuthStore.auth', context: context);

  @override
  Auth? get auth {
    _$authAtom.reportRead();
    return super.auth;
  }

  @override
  set auth(Auth? value) {
    _$authAtom.reportWrite(value, super.auth, () {
      super.auth = value;
    });
  }

  late final _$isLoadingAtom = Atom(
    name: '_AuthStore.isLoading',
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
    name: '_AuthStore.errorMessage',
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

  late final _$initiateAsyncAction = AsyncAction(
    '_AuthStore.initiate',
    context: context,
  );

  @override
  Future<void> initiate() {
    return _$initiateAsyncAction.run(() => super.initiate());
  }

  late final _$loginAsyncAction = AsyncAction(
    '_AuthStore.login',
    context: context,
  );

  @override
  Future<bool> login(String email, String password) {
    return _$loginAsyncAction.run(() => super.login(email, password));
  }

  late final _$registerAsyncAction = AsyncAction(
    '_AuthStore.register',
    context: context,
  );

  @override
  Future<bool> register(String email, String password, String name) {
    return _$registerAsyncAction.run(
      () => super.register(email, password, name),
    );
  }

  late final _$forgotPasswordAsyncAction = AsyncAction(
    '_AuthStore.forgotPassword',
    context: context,
  );

  @override
  Future<bool> forgotPassword(String email) {
    return _$forgotPasswordAsyncAction.run(() => super.forgotPassword(email));
  }

  late final _$signOutAsyncAction = AsyncAction(
    '_AuthStore.signOut',
    context: context,
  );

  @override
  Future<void> signOut() {
    return _$signOutAsyncAction.run(() => super.signOut());
  }

  late final _$updateNotificationSettingsAsyncAction = AsyncAction(
    '_AuthStore.updateNotificationSettings',
    context: context,
  );

  @override
  Future<bool> updateNotificationSettings(bool enabled) {
    return _$updateNotificationSettingsAsyncAction.run(
      () => super.updateNotificationSettings(enabled),
    );
  }

  late final _$updateDayRangeAsyncAction = AsyncAction(
    '_AuthStore.updateDayRange',
    context: context,
  );

  @override
  Future<bool> updateDayRange(
    int dayStartTime,
    int dayEndTime,
    int dailyEstimate,
  ) {
    return _$updateDayRangeAsyncAction.run(
      () => super.updateDayRange(dayStartTime, dayEndTime, dailyEstimate),
    );
  }

  @override
  String toString() {
    return '''
isReady: ${isReady},
auth: ${auth},
isLoading: ${isLoading},
errorMessage: ${errorMessage},
isAuthenticated: ${isAuthenticated},
hasDayRangeConfigured: ${hasDayRangeConfigured}
    ''';
  }
}
