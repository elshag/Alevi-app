// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'focus_reflection_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$FocusReflectionStore on _FocusReflectionStore, Store {
  Computed<bool>? _$hasReflectionTextComputed;

  @override
  bool get hasReflectionText => (_$hasReflectionTextComputed ??= Computed<bool>(
    () => super.hasReflectionText,
    name: '_FocusReflectionStore.hasReflectionText',
  )).value;

  late final _$aiFeedbackAtom = Atom(
    name: '_FocusReflectionStore.aiFeedback',
    context: context,
  );

  @override
  String? get aiFeedback {
    _$aiFeedbackAtom.reportRead();
    return super.aiFeedback;
  }

  @override
  set aiFeedback(String? value) {
    _$aiFeedbackAtom.reportWrite(value, super.aiFeedback, () {
      super.aiFeedback = value;
    });
  }

  late final _$isLoadingFeedbackAtom = Atom(
    name: '_FocusReflectionStore.isLoadingFeedback',
    context: context,
  );

  @override
  bool get isLoadingFeedback {
    _$isLoadingFeedbackAtom.reportRead();
    return super.isLoadingFeedback;
  }

  @override
  set isLoadingFeedback(bool value) {
    _$isLoadingFeedbackAtom.reportWrite(value, super.isLoadingFeedback, () {
      super.isLoadingFeedback = value;
    });
  }

  late final _$hasSubmittedReflectionAtom = Atom(
    name: '_FocusReflectionStore.hasSubmittedReflection',
    context: context,
  );

  @override
  bool get hasSubmittedReflection {
    _$hasSubmittedReflectionAtom.reportRead();
    return super.hasSubmittedReflection;
  }

  @override
  set hasSubmittedReflection(bool value) {
    _$hasSubmittedReflectionAtom.reportWrite(
      value,
      super.hasSubmittedReflection,
      () {
        super.hasSubmittedReflection = value;
      },
    );
  }

  late final _$reflectionTextAtom = Atom(
    name: '_FocusReflectionStore.reflectionText',
    context: context,
  );

  @override
  String get reflectionText {
    _$reflectionTextAtom.reportRead();
    return super.reflectionText;
  }

  @override
  set reflectionText(String value) {
    _$reflectionTextAtom.reportWrite(value, super.reflectionText, () {
      super.reflectionText = value;
    });
  }

  late final _$errorMessageAtom = Atom(
    name: '_FocusReflectionStore.errorMessage',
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

  late final _$completeReflectionAsyncAction = AsyncAction(
    '_FocusReflectionStore.completeReflection',
    context: context,
  );

  @override
  Future<void> completeReflection(String intention) {
    return _$completeReflectionAsyncAction.run(
      () => super.completeReflection(intention),
    );
  }

  late final _$generateAiAssessmentAsyncAction = AsyncAction(
    '_FocusReflectionStore.generateAiAssessment',
    context: context,
  );

  @override
  Future<void> generateAiAssessment({
    required String intention,
    required String reflection,
  }) {
    return _$generateAiAssessmentAsyncAction.run(
      () => super.generateAiAssessment(
        intention: intention,
        reflection: reflection,
      ),
    );
  }

  late final _$_FocusReflectionStoreActionController = ActionController(
    name: '_FocusReflectionStore',
    context: context,
  );

  @override
  void setReflectionText(String value) {
    final _$actionInfo = _$_FocusReflectionStoreActionController.startAction(
      name: '_FocusReflectionStore.setReflectionText',
    );
    try {
      return super.setReflectionText(value);
    } finally {
      _$_FocusReflectionStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void submitReflection() {
    final _$actionInfo = _$_FocusReflectionStoreActionController.startAction(
      name: '_FocusReflectionStore.submitReflection',
    );
    try {
      return super.submitReflection();
    } finally {
      _$_FocusReflectionStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void reset() {
    final _$actionInfo = _$_FocusReflectionStoreActionController.startAction(
      name: '_FocusReflectionStore.reset',
    );
    try {
      return super.reset();
    } finally {
      _$_FocusReflectionStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
aiFeedback: ${aiFeedback},
isLoadingFeedback: ${isLoadingFeedback},
hasSubmittedReflection: ${hasSubmittedReflection},
reflectionText: ${reflectionText},
errorMessage: ${errorMessage},
hasReflectionText: ${hasReflectionText}
    ''';
  }
}
