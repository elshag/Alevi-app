// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coach_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$CoachStore on _CoachStore, Store {
  late final _$messagesAtom = Atom(
    name: '_CoachStore.messages',
    context: context,
  );

  @override
  ObservableList<Message> get messages {
    _$messagesAtom.reportRead();
    return super.messages;
  }

  @override
  set messages(ObservableList<Message> value) {
    _$messagesAtom.reportWrite(value, super.messages, () {
      super.messages = value;
    });
  }

  late final _$isLoadingAtom = Atom(
    name: '_CoachStore.isLoading',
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
    name: '_CoachStore.errorMessage',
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

  late final _$initializeMessagesAsyncAction = AsyncAction(
    '_CoachStore.initializeMessages',
    context: context,
  );

  @override
  Future<void> initializeMessages(AppLocalizations l10n) {
    return _$initializeMessagesAsyncAction.run(
      () => super.initializeMessages(l10n),
    );
  }

  late final _$createTaskFromSuggestionAsyncAction = AsyncAction(
    '_CoachStore.createTaskFromSuggestion',
    context: context,
  );

  @override
  Future<void> createTaskFromSuggestion(TaskSuggestion suggestion) {
    return _$createTaskFromSuggestionAsyncAction.run(
      () => super.createTaskFromSuggestion(suggestion),
    );
  }

  late final _$sendMessageAsyncAction = AsyncAction(
    '_CoachStore.sendMessage',
    context: context,
  );

  @override
  Future<void> sendMessage(String text) {
    return _$sendMessageAsyncAction.run(() => super.sendMessage(text));
  }

  @override
  String toString() {
    return '''
messages: ${messages},
isLoading: ${isLoading},
errorMessage: ${errorMessage}
    ''';
  }
}
