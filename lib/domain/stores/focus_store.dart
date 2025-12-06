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
  int timeLeft = 25 * 60; // 25 minutes in seconds

  @observable
  String mode = "focus"; // 'focus' or 'break'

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
  void toggleTimer() {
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
  }

  @action
  void switchMode(String newMode) {
    mode = newMode;
    isRunning = false;
    _stopTimer();
    timeLeft = newMode == "focus" ? 25 * 60 : 5 * 60;
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (timeLeft > 0) {
        timeLeft--;
      } else {
        _stopTimer();
        isRunning = false;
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
