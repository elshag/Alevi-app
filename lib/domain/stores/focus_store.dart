import 'package:mobx/mobx.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter/foundation.dart';
import 'dart:async';
import '../entities/focus_session.dart';
import '../../data/datasources/focus_firestore_service.dart';
import 'auth_store.dart';

part 'focus_store.g.dart';

@singleton
class FocusStore = _FocusStore with _$FocusStore;

abstract class _FocusStore with Store {
  Timer? _timer;
  bool _hasShownWarning = false;
  DateTime? _timerStartTime;
  final FocusFirestoreService _focusFirestoreService;
  final AuthStore _authStore;

  _FocusStore(this._focusFirestoreService, this._authStore);

  @observable
  bool isRunning = false;

  @observable
  int timeLeft = 30;

  @observable
  String mode = "focus";

  @observable
  String? focusIntention;

  @observable
  String? focusReflection;

  Function()? onTimerComplete;
  Function()? onTimeWarning;

  @computed
  int get minutes => timeLeft ~/ 60;

  @computed
  int get seconds => timeLeft % 60;

  @computed
  double get progress {
    final totalTime = mode == "focus" ? 25 * 60 : 5 * 60;
    return ((totalTime - timeLeft) / totalTime) * 100;
  }

  @action
  void toggleTimer({String? intention}) {
    if (!isRunning && mode == "focus" && intention != null && intention.trim().isNotEmpty) {
      focusIntention = intention.trim();
      _timerStartTime = DateTime.now();
    }
    isRunning = !isRunning;
    if (isRunning) {
      _startTimer();
    } else {
      _stopTimer();
      _hasShownWarning = false;
    }
  }

  @action
  void resetTimer() {
    isRunning = false;
    _stopTimer();
    _hasShownWarning = false;
    _timerStartTime = null;
    timeLeft = mode == "focus" ? 25 * 60 : 5 * 60;
    if (mode == "focus") {
      focusIntention = null;
      focusReflection = null;
    }
  }

  @action
  void switchMode(String newMode) {
    mode = newMode;
    isRunning = false;
    _stopTimer();
    _hasShownWarning = false;
    _timerStartTime = null;
    timeLeft = newMode == "focus" ? 25 * 60 : 5 * 60;
    if (newMode == "focus") {
      focusIntention = null;
      focusReflection = null;
    }
  }

  @action
  void setFocusReflection(String reflection) {
    focusReflection = reflection.trim().isEmpty ? null : reflection.trim();
    
    if (focusIntention != null && _authStore.isAuthenticated) {
      _saveFocusSession();
    }
  }

  void _saveFocusSession() {
    if (focusIntention == null || !_authStore.isAuthenticated) return;
    
    final userId = _authStore.auth?.user.id;
    if (userId == null) return;

    final totalDuration = mode == "focus" ? 25 * 60 : 5 * 60;
    final actualDuration = _timerStartTime != null
        ? totalDuration - timeLeft
        : totalDuration;

    final session = FocusSession(
      id: '',
      intention: focusIntention!,
      reflection: focusReflection,
      durationSeconds: actualDuration,
    );

    _focusFirestoreService.createFocusSession(userId, session).then((_) {
      debugPrint('Focus session saved successfully');
    }).catchError((e) {
      debugPrint('Error saving focus session: $e');
    });
  }

  void _startTimer() {
    _hasShownWarning = false;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (timeLeft > 0) {
        timeLeft--;
        if (timeLeft == 10 && !_hasShownWarning) {
          _hasShownWarning = true;
          onTimeWarning?.call();
        }
      } else {
        _stopTimer();
        isRunning = false;
        if (mode == "focus" && focusIntention != null) {
          onTimerComplete?.call();
        }
      }
    });
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  void dispose() {
    _stopTimer();
  }
}
