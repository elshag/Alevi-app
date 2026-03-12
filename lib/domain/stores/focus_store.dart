import 'package:mobx/mobx.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter/foundation.dart';
import 'dart:async';
import '../entities/focus_session.dart';
import '../../data/datasources/focus_firestore_service.dart';
import '../../core/services/focus_timer_persistence_service.dart';
import 'auth_store.dart';

part 'focus_store.g.dart';

@singleton
class FocusStore = _FocusStore with _$FocusStore;

abstract class _FocusStore with Store {
  Timer? _timer;
  bool _hasShownWarning = false;
  DateTime? _timerStartTime;
  DateTime? _timerEndsAt;
  final FocusFirestoreService _focusFirestoreService;
  final AuthStore _authStore;
  final FocusTimerPersistenceService _persistence;

  _FocusStore(this._focusFirestoreService, this._authStore, this._persistence);

  @observable
  bool isRunning = false;

  @observable
  int timeLeft = 25 * 60; // default focus duration in seconds

  @observable
  String mode = "focus";

  @observable
  int focusDurationMinutes = 25;

  @observable
  int breakDurationMinutes = 5;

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
  int get totalDurationSeconds =>
      mode == "focus" ? focusDurationMinutes * 60 : breakDurationMinutes * 60;

  @computed
  double get progress {
    if (totalDurationSeconds <= 0) return 0;
    return ((totalDurationSeconds - timeLeft) / totalDurationSeconds) * 100;
  }

  @action
  void setFocusDurationMinutes(int minutes) {
    if (minutes < 1 || minutes > 120) return;
    focusDurationMinutes = minutes;
    if (!isRunning && mode == "focus") {
      timeLeft = focusDurationMinutes * 60;
    }
    _persistState();
  }

  @action
  void setBreakDurationMinutes(int minutes) {
    if (minutes < 1 || minutes > 60) return;
    breakDurationMinutes = minutes;
    if (!isRunning && mode == "break") {
      timeLeft = breakDurationMinutes * 60;
    }
    _persistState();
  }

  @action
  void toggleTimer({String? intention}) {
    if (!isRunning &&
        mode == "focus" &&
        intention != null &&
        intention.trim().isNotEmpty) {
      focusIntention = intention.trim();
      _timerStartTime = DateTime.now();
    }
    isRunning = !isRunning;
    if (isRunning) {
      _timerEndsAt = DateTime.now().add(Duration(seconds: timeLeft));
      _startTimer();
    } else {
      _stopTimer();
      _hasShownWarning = false;
      _timerEndsAt = null;
    }
    _persistState();
  }

  @action
  void resetTimer() {
    isRunning = false;
    _stopTimer();
    _hasShownWarning = false;
    _timerStartTime = null;
    _timerEndsAt = null;
    timeLeft = totalDurationSeconds;
    if (mode == "focus") {
      focusIntention = null;
      focusReflection = null;
    }
    _persistState();
  }

  @action
  void switchMode(String newMode) {
    mode = newMode;
    isRunning = false;
    _stopTimer();
    _hasShownWarning = false;
    _timerStartTime = null;
    _timerEndsAt = null;
    timeLeft = totalDurationSeconds;
    if (newMode == "focus") {
      focusIntention = null;
      focusReflection = null;
    }
    _persistState();
  }

  @action
  void setFocusReflection(String reflection) {
    focusReflection = reflection.trim().isEmpty ? null : reflection.trim();

    if (focusIntention != null && _authStore.isAuthenticated) {
      _saveFocusSession();
    }
  }

  @action
  Future<void> restoreFromPersistence() async {
    final state = await _persistence.load();
    if (state == null) return;
    mode = state.mode;
    focusDurationMinutes = state.focusDurationMinutes;
    breakDurationMinutes = state.breakDurationMinutes;
    focusIntention = state.focusIntention;
    if (state.timeLeftSeconds != null) {
      timeLeft = state.timeLeftSeconds!;
    } else {
      timeLeft = totalDurationSeconds;
    }
    if (state.isRunning && state.timerEndsAtMillis != null) {
      _timerEndsAt = DateTime.fromMillisecondsSinceEpoch(
        state.timerEndsAtMillis!,
      );
      final remaining = _timerEndsAt!.difference(DateTime.now()).inSeconds;
      if (remaining <= 0) {
        isRunning = false;
        _timerEndsAt = null;
        timeLeft = 0;
        if (mode == "focus" && focusIntention != null) {
          onTimerComplete?.call();
        }
      } else {
        timeLeft = remaining;
        isRunning = true;
        _startTimer();
      }
    } else {
      isRunning = false;
      _timerEndsAt = null;
    }
  }

  /// Call when app comes to foreground so timer stays accurate.
  @action
  void onAppResumed() {
    if (!isRunning || _timerEndsAt == null) return;
    final remaining = _timerEndsAt!.difference(DateTime.now()).inSeconds;
    if (remaining <= 0) {
      _stopTimer();
      isRunning = false;
      _timerEndsAt = null;
      timeLeft = 0;
      if (mode == "focus" && focusIntention != null) {
        onTimerComplete?.call();
      }
      _persistState();
    } else {
      timeLeft = remaining;
      _stopTimer();
      _startTimer();
    }
  }

  void _persistState() {
    _persistence.save(
      mode: mode,
      focusDurationMinutes: focusDurationMinutes,
      breakDurationMinutes: breakDurationMinutes,
      isRunning: isRunning,
      timerEndsAtMillis: _timerEndsAt?.millisecondsSinceEpoch,
      focusIntention: focusIntention,
      timeLeftSeconds: timeLeft,
    );
  }

  void _saveFocusSession() {
    if (focusIntention == null || !_authStore.isAuthenticated) return;

    final userId = _authStore.auth?.user.id;
    if (userId == null) return;

    final actualDuration = _timerStartTime != null
        ? totalDurationSeconds - timeLeft
        : totalDurationSeconds;

    final session = FocusSession(
      id: '',
      intention: focusIntention!,
      reflection: focusReflection,
      durationSeconds: actualDuration,
    );

    _focusFirestoreService
        .createFocusSession(userId, session)
        .then((_) {
          debugPrint('Focus session saved successfully');
        })
        .catchError((e) {
          debugPrint('Error saving focus session: $e');
        });
  }

  void _startTimer() {
    _hasShownWarning = false;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_timerEndsAt == null) return;
      final remaining = _timerEndsAt!.difference(DateTime.now()).inSeconds;
      if (remaining > 0) {
        timeLeft = remaining;
        if (remaining == 10 && !_hasShownWarning) {
          _hasShownWarning = true;
          onTimeWarning?.call();
        }
        _persistState();
      } else {
        timeLeft = 0;
        _stopTimer();
        isRunning = false;
        _timerEndsAt = null;
        if (mode == "focus" && focusIntention != null) {
          onTimerComplete?.call();
        }
        _persistState();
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
