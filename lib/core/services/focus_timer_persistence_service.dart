import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Persists focus timer state so it survives app close and backgrounding.
@singleton
class FocusTimerPersistenceService {
  static const _keyMode = 'focus_timer_mode';
  static const _keyFocusDurationMin = 'focus_timer_focus_duration_min';
  static const _keyBreakDurationMin = 'focus_timer_break_duration_min';
  static const _keyIsRunning = 'focus_timer_is_running';
  static const _keyTimerEndsAtMillis = 'focus_timer_ends_at_millis';
  static const _keyFocusIntention = 'focus_timer_focus_intention';
  static const _keyTimeLeft = 'focus_timer_time_left';

  Future<SharedPreferences> get _prefs async =>
      await SharedPreferences.getInstance();

  Future<FocusTimerState?> load() async {
    final prefs = await _prefs;
    final mode = prefs.getString(_keyMode);
    if (mode == null) return null;
    return FocusTimerState(
      mode: mode,
      focusDurationMinutes: prefs.getInt(_keyFocusDurationMin) ?? 25,
      breakDurationMinutes: prefs.getInt(_keyBreakDurationMin) ?? 5,
      isRunning: prefs.getBool(_keyIsRunning) ?? false,
      timerEndsAtMillis: prefs.getInt(_keyTimerEndsAtMillis),
      focusIntention: prefs.getString(_keyFocusIntention),
      timeLeftSeconds: prefs.getInt(_keyTimeLeft),
    );
  }

  Future<void> save({
    required String mode,
    required int focusDurationMinutes,
    required int breakDurationMinutes,
    required bool isRunning,
    int? timerEndsAtMillis,
    String? focusIntention,
    int? timeLeftSeconds,
  }) async {
    final prefs = await _prefs;
    await prefs.setString(_keyMode, mode);
    await prefs.setInt(_keyFocusDurationMin, focusDurationMinutes);
    await prefs.setInt(_keyBreakDurationMin, breakDurationMinutes);
    await prefs.setBool(_keyIsRunning, isRunning);
    if (timerEndsAtMillis != null) {
      await prefs.setInt(_keyTimerEndsAtMillis, timerEndsAtMillis);
    } else {
      await prefs.remove(_keyTimerEndsAtMillis);
    }
    if (focusIntention != null) {
      await prefs.setString(_keyFocusIntention, focusIntention);
    } else {
      await prefs.remove(_keyFocusIntention);
    }
    if (timeLeftSeconds != null) {
      await prefs.setInt(_keyTimeLeft, timeLeftSeconds);
    } else {
      await prefs.remove(_keyTimeLeft);
    }
  }
}

class FocusTimerState {
  final String mode;
  final int focusDurationMinutes;
  final int breakDurationMinutes;
  final bool isRunning;
  final int? timerEndsAtMillis;
  final String? focusIntention;
  final int? timeLeftSeconds;

  FocusTimerState({
    required this.mode,
    required this.focusDurationMinutes,
    required this.breakDurationMinutes,
    required this.isRunning,
    this.timerEndsAtMillis,
    this.focusIntention,
    this.timeLeftSeconds,
  });
}
