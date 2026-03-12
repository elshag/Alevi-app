import 'package:mobx/mobx.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter/foundation.dart';
import '../../core/services/ai_focus_service.dart';
import 'focus_store.dart';

part 'focus_reflection_store.g.dart';

@singleton
class FocusReflectionStore = _FocusReflectionStore with _$FocusReflectionStore;

abstract class _FocusReflectionStore with Store {
  final AiFocusService _aiFocusService;
  final FocusStore _focusStore;

  _FocusReflectionStore(this._aiFocusService, this._focusStore);

  @observable
  String? aiFeedback;

  @observable
  bool isLoadingFeedback = false;

  @observable
  bool hasSubmittedReflection = false;

  @observable
  String reflectionText = '';

  @observable
  String? errorMessage;

  @computed
  bool get hasReflectionText => reflectionText.trim().isNotEmpty;

  @action
  void setReflectionText(String value) {
    reflectionText = value;
  }

  @action
  Future<void> completeReflection(String intention) async {
    if (!hasReflectionText) return;
    submitReflection();
    await generateAiAssessment(
      intention: intention,
      reflection: reflectionText.trim(),
    );
  }

  @action
  Future<void> generateAiAssessment({
    required String intention,
    required String reflection,
  }) async {
    if (reflection.trim().isEmpty) {
      debugPrint('⚠️ Reflection is empty, skipping AI assessment');
      return;
    }

    debugPrint('🤖 Starting AI productivity assessment...');
    debugPrint('   Intention: $intention');
    debugPrint('   Reflection: $reflection');

    isLoadingFeedback = true;
    errorMessage = null;

    try {
      final totalDuration = _focusStore.totalDurationSeconds;
      final actualDuration = totalDuration - _focusStore.timeLeft;

      debugPrint(
        '   Duration: $actualDuration seconds (${actualDuration ~/ 60} minutes)',
      );

      final assessment = await _aiFocusService.assessProductivity(
        intention: intention,
        reflection: reflection,
        durationSeconds: actualDuration,
      );

      debugPrint(
        '✅ AI assessment received: ${assessment.substring(0, assessment.length > 100 ? 100 : assessment.length)}...',
      );
      aiFeedback = assessment;
    } catch (e, stackTrace) {
      debugPrint('❌ Error generating AI assessment: $e');
      debugPrint('Stack trace: $stackTrace');
      errorMessage = 'Unable to generate assessment. Please try again.';
      aiFeedback = errorMessage;
    } finally {
      isLoadingFeedback = false;
    }
  }

  @action
  void submitReflection() {
    hasSubmittedReflection = true;
  }

  @action
  void reset() {
    aiFeedback = null;
    isLoadingFeedback = false;
    hasSubmittedReflection = false;
    reflectionText = '';
    errorMessage = null;
  }
}
