import 'package:injectable/injectable.dart';
import 'package:flutter/foundation.dart';
import '../../domain/entities/task.dart';
import '../../domain/entities/task_status.dart';
import 'push_notification_service.dart';

@singleton
class TaskTimerService {
  final PushNotificationService _pushNotificationService;

  final Map<String, int> _scheduledNotifications = {};

  TaskTimerService(this._pushNotificationService);

  Future<void> scheduleNotificationForTask(Task task) async {
    if (task.status != TaskStatus.inProgress) {
      debugPrint('Cannot schedule notification: task "${task.title}" is not in_progress');
      return;
    }

    if (task.estimate == null || task.estimate == 0) {
      debugPrint('Cannot schedule notification: task "${task.title}" has no estimate');
      return;
    }

    if (task.startedAt == null) {
      debugPrint('Cannot schedule notification: task "${task.title}" has no startedAt time');
      return;
    }

    await cancelNotificationForTask(task.id);

    final totalMinutes = task.totalTimeMinutes;
    final startTime = task.startedAt!;
    final now = DateTime.now();

    final time80Percent = startTime.add(Duration(minutes: (totalMinutes * 0.8).round()));
    final time95Percent = startTime.add(Duration(minutes: (totalMinutes * 0.95).round()));
    final expirationTime = startTime.add(Duration(minutes: totalMinutes));

    debugPrint('Scheduling notifications for task "${task.title}":');
    debugPrint('  Start time: $startTime');
    debugPrint('  80% at: $time80Percent (${time80Percent.difference(now).inMinutes} min from now)');
    debugPrint('  95% at: $time95Percent (${time95Percent.difference(now).inMinutes} min from now)');
    debugPrint('  100% at: $expirationTime (${expirationTime.difference(now).inMinutes} min from now)');

    if (time80Percent.isAfter(now)) {
      final notificationId = await _pushNotificationService.scheduleCoachingNotification(
        taskId: task.id,
        taskTitle: task.title,
        scheduledTime: time80Percent,
        percentage: 0.80,
        minutesLeft: totalMinutes - (totalMinutes * 0.8).round(),
      );
      if (notificationId != null) {
        _scheduledNotifications['${task.id}_80'] = notificationId;
        debugPrint('Scheduled 80% notification for task "${task.title}" at $time80Percent');
      }
    }

    if (time95Percent.isAfter(now)) {
      final notificationId = await _pushNotificationService.scheduleCoachingNotification(
        taskId: task.id,
        taskTitle: task.title,
        scheduledTime: time95Percent,
        percentage: 0.95,
        minutesLeft: totalMinutes - (totalMinutes * 0.95).round(),
      );
      if (notificationId != null) {
        _scheduledNotifications['${task.id}_95'] = notificationId;
        debugPrint('Scheduled 95% notification for task "${task.title}" at $time95Percent');
      }
    }

    if (expirationTime.isAfter(now)) {
      final notificationId = await _pushNotificationService.scheduleCoachingNotification(
        taskId: task.id,
        taskTitle: task.title,
        scheduledTime: expirationTime,
        percentage: 1.0,
        minutesLeft: 0,
      );
      if (notificationId != null) {
        _scheduledNotifications['${task.id}_100'] = notificationId;
        debugPrint('Scheduled 100% notification for task "${task.title}" at $expirationTime');
      }
    } else {
      debugPrint('Task "${task.title}" has already expired, skipping notifications');
    }

    // Log all pending notifications for debugging
    await _pushNotificationService.logPendingNotifications();
  }

  Future<void> cancelNotificationForTask(String taskId) async {
    final keysToRemove = <String>[];
    for (final key in _scheduledNotifications.keys) {
      if (key.startsWith('${taskId}_')) {
        final notificationId = _scheduledNotifications[key]!;
        await _pushNotificationService.cancelNotification(notificationId);
        keysToRemove.add(key);
      }
    }
    for (final key in keysToRemove) {
      _scheduledNotifications.remove(key);
    }
    if (keysToRemove.isNotEmpty) {
      debugPrint('Cancelled ${keysToRemove.length} notification(s) for task $taskId');
    }
  }

  void dispose() {
    _scheduledNotifications.clear();
  }
}

