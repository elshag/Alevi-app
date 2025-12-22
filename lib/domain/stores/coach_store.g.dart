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

  late final _$_CoachStoreActionController = ActionController(
    name: '_CoachStore',
    context: context,
  );

  @override
  void initializeMessages(AppLocalizations l10n) {
    final _$actionInfo = _$_CoachStoreActionController.startAction(
      name: '_CoachStore.initializeMessages',
    );
    try {
      return super.initializeMessages(l10n);
    } finally {
      _$_CoachStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void sendMessage(String text) {
    final _$actionInfo = _$_CoachStoreActionController.startAction(
      name: '_CoachStore.sendMessage',
    );
    try {
      return super.sendMessage(text);
    } finally {
      _$_CoachStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
messages: ${messages}
    ''';
  }
}
