import 'package:injectable/injectable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;

@singleton
class ReminderService {
  final Map<String, int> _notificationIds = {};
  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  ReminderService() {
    _initialize();
  }

  Future<void> _initialize() async {
    if (_initialized) return;
    
    try {
      tz.initializeTimeZones();
      
      const AndroidInitializationSettings androidSettings =
          AndroidInitializationSettings('@mipmap/ic_launcher');

      const DarwinInitializationSettings iosSettings =
          DarwinInitializationSettings(
        requestAlertPermission: true,
        requestBadgePermission: true,
        requestSoundPermission: true,
      );

      const InitializationSettings initSettings = InitializationSettings(
        android: androidSettings,
        iOS: iosSettings,
      );

      await _localNotifications.initialize(initSettings);

      const AndroidNotificationChannel channel = AndroidNotificationChannel(
        'reminder_channel',
        'Task Reminders',
        description: 'Notifications for task reminders',
        importance: Importance.high,
        playSound: true,
      );

      await _localNotifications
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>()
          ?.createNotificationChannel(channel);

      _initialized = true;
      debugPrint('ReminderService initialized successfully');
    } catch (e) {
      debugPrint('Error initializing ReminderService: $e');
    }
  }

  Future<void> scheduleReminder({
    required String taskId,
    required String taskTitle,
    required DateTime reminderTime,
  }) async {
    try {
      if (!_initialized) {
        await _initialize();
      }

      final alarmTime = reminderTime.subtract(const Duration(minutes: 10));
      
      if (alarmTime.isBefore(DateTime.now())) {
        debugPrint('Alarm time is in the past, skipping schedule for task: $taskId');
        return;
      }

      if (_notificationIds.containsKey(taskId)) {
        await cancelReminder(taskId);
      }

      final notificationId = taskId.hashCode.abs() % 2147483647;

      const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
        'reminder_channel',
        'Task Reminders',
        channelDescription: 'Notifications for task reminders',
        importance: Importance.high,
        priority: Priority.high,
        showWhen: true,
        playSound: true,
        enableVibration: true,
      );

      const DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      );

      const NotificationDetails notificationDetails = NotificationDetails(
        android: androidDetails,
        iOS: iosDetails,
      );

      final scheduledDate = tz.TZDateTime.from(alarmTime, tz.local);

      await _localNotifications.zonedSchedule(
        notificationId,
        'Reminder: $taskTitle',
        'You have a task in 10 minutes',
        scheduledDate,
        notificationDetails,
        payload: 'reminder|$taskId',
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
      );

      _notificationIds[taskId] = notificationId;
      debugPrint('Scheduled reminder alarm for task "$taskTitle" at $alarmTime (10 min before $reminderTime)');
    } catch (e) {
      debugPrint('Error scheduling reminder: $e');
    }
  }

  Future<void> cancelReminder(String taskId) async {
    try {
      final notificationId = _notificationIds[taskId];
      if (notificationId != null) {
        await _localNotifications.cancel(notificationId);
        _notificationIds.remove(taskId);
        debugPrint('Cancelled reminder for task: $taskId');
      }
    } catch (e) {
      debugPrint('Error cancelling reminder: $e');
    }
  }
}
