import 'package:flutter/material.dart';
import 'package:mobx/mobx.dart';
import 'package:injectable/injectable.dart';
import 'auth_store.dart';

part 'day_range_store.g.dart';

@singleton
class DayRangeStore = _DayRangeStore with _$DayRangeStore;

abstract class _DayRangeStore with Store {
  final AuthStore _authStore;

  _DayRangeStore(this._authStore) {
    _init();
  }

  void _init() {
    _initializeFromUser();

    reaction((_) => _authStore.auth, (auth) {
      _initializeFromUser();
    });
  }

  void _initializeFromUser() {
    final user = _authStore.auth?.user;
    if (user?.dayStartTime != null && user?.dayEndTime != null) {
      startTime = TimeOfDay(
        hour: user!.dayStartTime! ~/ 60,
        minute: user.dayStartTime! % 60,
      );
      endTime = TimeOfDay(
        hour: user.dayEndTime! ~/ 60,
        minute: user.dayEndTime! % 60,
      );
      final calculatedDuration = _calculateDuration(startTime, endTime);
      dailyEstimate = user.dailyEstimate ?? calculatedDuration;
    } else {
      startTime = const TimeOfDay(hour: 9, minute: 0);
      endTime = const TimeOfDay(hour: 18, minute: 0);
      dailyEstimate = _calculateDuration(startTime, endTime);
    }
  }

  /// Reloads start/end time and daily estimate from the current user.
  /// Call this when leaving the day range setup without saving to discard edits.
  @action
  void resetFromUser() {
    _initializeFromUser();
  }

  @observable
  TimeOfDay startTime = const TimeOfDay(hour: 9, minute: 0);

  @observable
  TimeOfDay endTime = const TimeOfDay(hour: 18, minute: 0);

  @observable
  int dailyEstimate = 540;

  @observable
  bool isLoading = false;

  @observable
  String? errorMessage;

  @action
  void setStartTime(TimeOfDay time) {
    startTime = time;
    dailyEstimate = _calculateDuration(startTime, endTime);
  }

  @action
  void setEndTime(TimeOfDay time) {
    endTime = time;
    dailyEstimate = _calculateDuration(startTime, endTime);
  }

  @action
  void setDailyEstimate(int estimate) {
    dailyEstimate = estimate;
  }

  int _calculateDuration(TimeOfDay start, TimeOfDay end) {
    final startMinutes = start.hour * 60 + start.minute;
    final endMinutes = end.hour * 60 + end.minute;
    if (endMinutes > startMinutes) {
      return endMinutes - startMinutes;
    }
    return (24 * 60 - startMinutes) + endMinutes;
  }

  @action
  Future<bool> saveDayRange() async {
    isLoading = true;
    errorMessage = null;

    try {
      final startMinutes = startTime.hour * 60 + startTime.minute;
      final endMinutes = endTime.hour * 60 + endTime.minute;

      if (endMinutes <= startMinutes) {
        errorMessage = 'Day end time must be after day start time';
        isLoading = false;
        return false;
      }

      final success = await _authStore.updateDayRange(
        startMinutes,
        endMinutes,
        dailyEstimate,
      );

      isLoading = false;
      return success;
    } catch (e) {
      errorMessage = 'Failed to save day range';
      isLoading = false;
      return false;
    }
  }
}
