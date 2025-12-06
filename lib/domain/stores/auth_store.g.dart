// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$AuthStore on _AuthStore, Store {
  Computed<bool?>? _$isAuthenticatedComputed;

  @override
  bool? get isAuthenticated => (_$isAuthenticatedComputed ??= Computed<bool?>(
    () => super.isAuthenticated,
    name: '_AuthStore.isAuthenticated',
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

  late final _$initiateAsyncAction = AsyncAction(
    '_AuthStore.initiate',
    context: context,
  );

  @override
  Future<void> initiate() {
    return _$initiateAsyncAction.run(() => super.initiate());
  }

  late final _$setAuthAsyncAction = AsyncAction(
    '_AuthStore.setAuth',
    context: context,
  );

  @override
  Future<void> setAuth(Auth? newAuth) {
    return _$setAuthAsyncAction.run(() => super.setAuth(newAuth));
  }

  late final _$signOutAsyncAction = AsyncAction(
    '_AuthStore.signOut',
    context: context,
  );

  @override
  Future<void> signOut() {
    return _$signOutAsyncAction.run(() => super.signOut());
  }

  @override
  String toString() {
    return '''
isReady: ${isReady},
auth: ${auth},
isAuthenticated: ${isAuthenticated}
    ''';
  }
}
