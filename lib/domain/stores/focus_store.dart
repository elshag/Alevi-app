import 'package:mobx/mobx.dart';
import 'package:injectable/injectable.dart';
import 'dart:async';

part 'focus_store.g.dart';

@singleton
class FocusStore = _FocusStore with _$FocusStore;

abstract class _FocusStore with Store {
  Timer? _timer;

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
    }
    isRunning = !isRunning;
    if (isRunning) {
      _startTimer();
    } else {
      _stopTimer();
    }
  }

  @action
  void resetTimer() {
    isRunning = false;
    _stopTimer();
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
    timeLeft = newMode == "focus" ? 25 * 60 : 5 * 60;
    if (newMode == "focus") {
      focusIntention = null;
      focusReflection = null;
    }
  }

  @action
  void setFocusReflection(String reflection) {
    focusReflection = reflection.trim().isEmpty ? null : reflection.trim();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (timeLeft > 0) {
        timeLeft--;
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
