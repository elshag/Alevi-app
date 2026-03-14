import 'dart:async';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:injectable/injectable.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;
import 'coaching_message_service.dart';

Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  debugPrint('Handling background message: ${message.messageId}');
  debugPrint('Message data: ${message.data}');
}

@singleton
class PushNotificationService {
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();
  final CoachingMessageService _coachingMessageService;

  StreamSubscription<RemoteMessage>? _messageSubscription;

  String? _fcmToken;
  bool _initialized = false;

  Function(String taskId, String actionId)? onNotificationAction;

  PushNotificationService(this._coachingMessageService);

  String? get fcmToken => _fcmToken;
  bool get isInitialized => _initialized;

  void setNotificationActionHandler(
    Function(String taskId, String actionId) handler,
  ) {
    onNotificationAction = handler;
  }

  Future<void> initialize() async {
    if (_initialized) {
      debugPrint('PushNotificationService already initialized');
      return;
    }

    try {
      tz.initializeTimeZones();

      final NotificationSettings settings = await _requestPermissions();

      if (settings.authorizationStatus == AuthorizationStatus.authorized) {
        debugPrint('User granted notification permission');
      } else if (settings.authorizationStatus ==
          AuthorizationStatus.provisional) {
        debugPrint('User granted provisional notification permission');
      } else {
        debugPrint(
          'User declined or has not accepted notification permissions',
        );
      }

      await _initializeLocalNotifications();

      await _getFCMToken();

      await _configureMessageHandlers();

      // Listen for token refresh
      _firebaseMessaging.onTokenRefresh.listen((newToken) {
        _fcmToken = newToken;
        debugPrint(
          '═══════════════════════════════════════════════════════════',
        );
        debugPrint('FCM TOKEN REFRESHED: $newToken');
        debugPrint(
          '═══════════════════════════════════════════════════════════',
        );
        print('═══════════════════════════════════════════════════════════');
        print('FCM TOKEN REFRESHED: $newToken');
        print('═══════════════════════════════════════════════════════════');
        _onTokenRefresh(newToken);
      });

      _initialized = true;
      debugPrint('PushNotificationService initialized successfully');
    } catch (e) {
      debugPrint('Error initializing PushNotificationService: $e');
      rethrow;
    }
  }

  /// Request notification permissions
  Future<NotificationSettings> _requestPermissions() async {
    NotificationSettings settings = await _firebaseMessaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );
    return settings;
  }

  /// Initialize local notifications plugin
  Future<void> _initializeLocalNotifications() async {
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

    await _localNotifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );

    // Create notification channel for Android
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'high_importance_channel',
      'High Importance Notifications',
      description: 'This channel is used for important notifications',
      importance: Importance.high,
      playSound: true,
    );

    await _localNotifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(channel);
  }

  /// Get FCM token
  Future<void> _getFCMToken() async {
    try {
      _fcmToken = await _firebaseMessaging.getToken();
      if (_fcmToken != null) {
        debugPrint(
          '═══════════════════════════════════════════════════════════',
        );
        debugPrint('FCM TOKEN: $_fcmToken');
        debugPrint(
          '═══════════════════════════════════════════════════════════',
        );
        print('═══════════════════════════════════════════════════════════');
        print('FCM TOKEN: $_fcmToken');
        print('═══════════════════════════════════════════════════════════');
        await _onTokenRefresh(_fcmToken!);
      } else {
        debugPrint('FCM Token is null');
      }
    } catch (e) {
      debugPrint('Error getting FCM token: $e');
    }
  }

  /// Configure message handlers for different app states
  Future<void> _configureMessageHandlers() async {
    // Set the background message handler
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

    // Handle foreground messages
    _messageSubscription = FirebaseMessaging.onMessage.listen((
      RemoteMessage message,
    ) {
      debugPrint('Received foreground message: ${message.messageId}');
      _handleForegroundMessage(message);
    });

    // Handle messages when app is opened from terminated state
    RemoteMessage? initialMessage = await _firebaseMessaging
        .getInitialMessage();
    if (initialMessage != null) {
      debugPrint('App opened from terminated state via notification');
      _handleNotificationTap(initialMessage);
    }

    // Handle messages when app is in background and opened via notification
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      debugPrint('App opened from background via notification');
      _handleNotificationTap(message);
    });
  }

  /// Handle foreground messages by showing local notification
  Future<void> _handleForegroundMessage(RemoteMessage message) async {
    RemoteNotification? notification = message.notification;

    if (notification != null) {
      const AndroidNotificationDetails androidDetails =
          AndroidNotificationDetails(
            'high_importance_channel',
            'High Importance Notifications',
            channelDescription:
                'This channel is used for important notifications',
            importance: Importance.high,
            priority: Priority.high,
            showWhen: true,
            playSound: true,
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

      await _localNotifications.show(
        notification.hashCode,
        notification.title,
        notification.body,
        notificationDetails,
        payload: message.data.toString(),
      );
    }
  }

  /// Handle notification tap
  void _handleNotificationTap(RemoteMessage message) {
    debugPrint('Notification tapped: ${message.messageId}');
    debugPrint('Notification data: ${message.data}');

    // Extract navigation data if present
    final data = message.data;
    if (data.containsKey('route')) {
      // Navigate to specific route if provided
      // You can inject AppNavigator here if needed
      debugPrint('Navigate to route: ${data['route']}');
    }

    // Handle other notification data as needed
    // e.g., deep links, actions, etc.
  }

  /// Handle local notification tap and actions
  void _onNotificationTapped(NotificationResponse response) {
    debugPrint('Local notification tapped: ${response.payload}');
    debugPrint('Action ID: ${response.actionId}');

    // Handle notification actions
    if (response.actionId != null && response.actionId != '0') {
      // Action button was tapped (not the notification itself)
      final payload = response.payload;
      if (payload != null && payload.startsWith('task|')) {
        final taskId = payload.substring(5);
        final actionId = response.actionId!;
        if (onNotificationAction != null) {
          onNotificationAction!(taskId, actionId);
        }
      }
    } else if (response.payload != null) {
      final payload = response.payload!;
      if (payload.startsWith('task|')) {
        final taskId = payload.substring(5);
        debugPrint('Navigate to task: $taskId');
      }
    }
  }

  Future<void> _onTokenRefresh(String token) async {
    debugPrint('FCM Token saved/updated: $token');
  }

  Future<void> subscribeToTopic(String topic) async {
    try {
      await _firebaseMessaging.subscribeToTopic(topic);
      debugPrint('Subscribed to topic: $topic');
    } catch (e) {
      debugPrint('Error subscribing to topic $topic: $e');
    }
  }

  Future<void> unsubscribeFromTopic(String topic) async {
    try {
      await _firebaseMessaging.unsubscribeFromTopic(topic);
      debugPrint('Unsubscribed from topic: $topic');
    } catch (e) {
      debugPrint('Error unsubscribing from topic $topic: $e');
    }
  }

  Future<void> deleteToken() async {
    try {
      await _firebaseMessaging.deleteToken();
      _fcmToken = null;
      debugPrint('FCM Token deleted');
    } catch (e) {
      debugPrint('Error deleting FCM token: $e');
    }
  }

  Future<int?> scheduleCoachingNotification({
    required String taskId,
    required String taskTitle,
    required DateTime scheduledTime,
    required double percentage,
    required int minutesLeft,
  }) async {
    try {
      if (!_initialized) {
        debugPrint(
          'ERROR: PushNotificationService not initialized. Cannot schedule notification.',
        );
        return null;
      }

      final now = DateTime.now();
      final delay = scheduledTime.difference(now);

      debugPrint('═══════════════════════════════════════════════════════════');
      debugPrint('Scheduling notification for task: $taskTitle');
      debugPrint('Current time: $now');
      debugPrint('Scheduled time: $scheduledTime');
      debugPrint(
        'Delay: ${delay.inMinutes} minutes (${delay.inSeconds} seconds)',
      );
      debugPrint('Percentage: ${(percentage * 100).round()}%');

      if (delay.isNegative) {
        debugPrint(
          'ERROR: Cannot schedule notification - scheduled time is in the past',
        );
        debugPrint(
          '═══════════════════════════════════════════════════════════',
        );
        return null;
      }

      // Check if delay is too small (less than 1 second) - might cause issues
      if (delay.inSeconds < 1) {
        debugPrint(
          'WARNING: Delay is less than 1 second, scheduling for 1 second from now',
        );
        scheduledTime = now.add(const Duration(seconds: 1));
      }

      final message = _coachingMessageService.getMessage(
        percentage: percentage,
        minutesLeft: minutesLeft,
        taskTitle: taskTitle,
      );

      // Generate notification ID that fits in 32-bit integer range [-2^31, 2^31 - 1]
      // Use modulo to ensure it stays within valid range (max 2,147,483,647)
      final baseId = taskId.hashCode.abs() % 100000; // Keep base ID reasonable
      final percentageId = (percentage * 100).round();
      final notificationId =
          (baseId * 1000 + percentageId) % 2147483647; // Max 32-bit signed int

      final actions = message.actions.map((action) {
        return AndroidNotificationAction(
          action.id,
          action.label,
          showsUserInterface: false,
        );
      }).toList();

      final AndroidNotificationDetails androidDetails =
          AndroidNotificationDetails(
            'high_importance_channel',
            'High Importance Notifications',
            channelDescription:
                'This channel is used for important notifications',
            importance: Importance.high,
            priority: Priority.high,
            showWhen: true,
            playSound: true,
            enableVibration: true,
            styleInformation: BigTextStyleInformation(
              message.body,
              contentTitle: message.title,
            ),
            actions: actions,
          );

      const DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      );

      final NotificationDetails notificationDetails = NotificationDetails(
        android: androidDetails,
        iOS: iosDetails,
      );

      // Convert to timezone-aware datetime
      final scheduledDate = tz.TZDateTime.from(scheduledTime, tz.local);

      debugPrint('Timezone-aware scheduled date: $scheduledDate');

      final payload = 'task|$taskId';

      try {
        await _localNotifications.zonedSchedule(
          notificationId,
          message.title,
          message.body,
          scheduledDate,
          notificationDetails,
          payload: payload,
          androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
          uiLocalNotificationDateInterpretation:
              UILocalNotificationDateInterpretation.absoluteTime,
        );

        debugPrint('✅ Successfully scheduled notification ID: $notificationId');
        debugPrint('   Title: ${message.title}');
        debugPrint('   Body: ${message.body}');
        debugPrint('   Actions: ${actions.length}');
        debugPrint('   Scheduled for: $scheduledDate');
        debugPrint(
          '═══════════════════════════════════════════════════════════',
        );
        return notificationId;
      } catch (exactAlarmError) {
        // Fallback: Try with inexact scheduling if exact fails
        debugPrint(
          '⚠️ Exact alarm scheduling failed, trying with inexact mode: $exactAlarmError',
        );
        try {
          await _localNotifications.zonedSchedule(
            notificationId,
            message.title,
            message.body,
            scheduledDate,
            notificationDetails,
            payload: payload,
            androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
            uiLocalNotificationDateInterpretation:
                UILocalNotificationDateInterpretation.absoluteTime,
          );
          debugPrint(
            '✅ Scheduled notification using inexact mode (may be delayed by Android)',
          );
          debugPrint(
            '═══════════════════════════════════════════════════════════',
          );
          return notificationId;
        } catch (inexactError) {
          debugPrint(
            '❌ Both exact and inexact scheduling failed: $inexactError',
          );
          rethrow;
        }
      }
    } catch (e, stackTrace) {
      debugPrint('═══════════════════════════════════════════════════════════');
      debugPrint('❌ ERROR scheduling coaching notification: $e');
      debugPrint('Stack trace: $stackTrace');
      debugPrint('═══════════════════════════════════════════════════════════');
      return null;
    }
  }

  Future<int?> scheduleTaskExpirationNotification({
    required String taskId,
    required String taskTitle,
    required DateTime expirationTime,
  }) async {
    try {
      final now = DateTime.now();
      final delay = expirationTime.difference(now);

      if (delay.isNegative) {
        debugPrint(
          'Cannot schedule notification: expiration time is in the past',
        );
        return null;
      }

      final notificationId = taskId.hashCode.abs();

      const AndroidNotificationDetails androidDetails =
          AndroidNotificationDetails(
            'high_importance_channel',
            'High Importance Notifications',
            channelDescription:
                'This channel is used for important notifications',
            importance: Importance.high,
            priority: Priority.high,
            showWhen: true,
            playSound: true,
            enableVibration: true,
            styleInformation: BigTextStyleInformation(''),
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

      final scheduledDate = tz.TZDateTime.from(expirationTime, tz.local);

      await _localNotifications.zonedSchedule(
        notificationId,
        'Time Expiring Soon',
        'Your time is going to expire for "${taskTitle}"',
        scheduledDate,
        notificationDetails,
        payload: 'task_expiration_$taskId',
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
      );

      debugPrint('Scheduled notification for task $taskId at $expirationTime');
      return notificationId;
    } catch (e) {
      debugPrint('Error scheduling task expiration notification: $e');
      return null;
    }
  }

  Future<void> cancelNotification(int notificationId) async {
    try {
      await _localNotifications.cancel(notificationId);
      debugPrint('Cancelled notification $notificationId');
    } catch (e) {
      debugPrint('Error cancelling notification: $e');
    }
  }

  Future<void> cancelAllNotifications() async {
    try {
      await _localNotifications.cancelAll();
      debugPrint('Cancelled all notifications');
    } catch (e) {
      debugPrint('Error cancelling all notifications: $e');
    }
  }

  /// Get all pending notifications (for debugging)
  Future<void> logPendingNotifications() async {
    try {
      final pending = await _localNotifications.pendingNotificationRequests();
      debugPrint('═══════════════════════════════════════════════════════════');
      debugPrint('Pending notifications: ${pending.length}');
      if (pending.isEmpty) {
        debugPrint('  No pending notifications found');
      } else {
        for (var notification in pending) {
          debugPrint('  ID: ${notification.id}, Title: ${notification.title}');
          debugPrint('    Body: ${notification.body}');
          debugPrint('    Payload: ${notification.payload}');
        }
      }
      debugPrint('═══════════════════════════════════════════════════════════');
    } catch (e) {
      debugPrint('Error getting pending notifications: $e');
    }
  }

  /// Schedule a test notification in a few seconds (for debugging)
  Future<void> scheduleTestNotification({int seconds = 5}) async {
    try {
      if (!_initialized) {
        debugPrint(
          'ERROR: PushNotificationService not initialized. Cannot schedule test notification.',
        );
        return;
      }

      final scheduledTime = DateTime.now().add(Duration(seconds: seconds));
      final scheduledDate = tz.TZDateTime.from(scheduledTime, tz.local);

      debugPrint('═══════════════════════════════════════════════════════════');
      debugPrint('Scheduling TEST notification');
      debugPrint('Current time: ${DateTime.now()}');
      debugPrint('Scheduled time: $scheduledTime');
      debugPrint('In $seconds seconds');

      const AndroidNotificationDetails androidDetails =
          AndroidNotificationDetails(
            'high_importance_channel',
            'High Importance Notifications',
            channelDescription:
                'This channel is used for important notifications',
            importance: Importance.high,
            priority: Priority.high,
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

      try {
        await _localNotifications.zonedSchedule(
          999998,
          'Test Notification',
          'This is a test notification scheduled $seconds seconds from now',
          scheduledDate,
          notificationDetails,
          androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
          uiLocalNotificationDateInterpretation:
              UILocalNotificationDateInterpretation.absoluteTime,
        );
        debugPrint('✅ Test notification scheduled for $scheduledTime');
      } catch (e) {
        // Fallback to inexact if exact fails
        debugPrint('⚠️ Exact scheduling failed, trying inexact: $e');
        await _localNotifications.zonedSchedule(
          999998,
          'Test Notification',
          'This is a test notification scheduled $seconds seconds from now',
          scheduledDate,
          notificationDetails,
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
          uiLocalNotificationDateInterpretation:
              UILocalNotificationDateInterpretation.absoluteTime,
        );
        debugPrint('✅ Test notification scheduled using inexact mode');
      }
      debugPrint('═══════════════════════════════════════════════════════════');
    } catch (e, stackTrace) {
      debugPrint('═══════════════════════════════════════════════════════════');
      debugPrint('❌ Error scheduling test notification: $e');
      debugPrint('Stack trace: $stackTrace');
      debugPrint('═══════════════════════════════════════════════════════════');
    }
  }

  /// Show an immediate notification (for testing)
  Future<void> showTestNotification() async {
    try {
      if (!_initialized) {
        debugPrint('ERROR: PushNotificationService not initialized.');
        return;
      }

      const AndroidNotificationDetails androidDetails =
          AndroidNotificationDetails(
            'high_importance_channel',
            'High Importance Notifications',
            channelDescription:
                'This channel is used for important notifications',
            importance: Importance.high,
            priority: Priority.high,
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

      await _localNotifications.show(
        999997,
        'Test Notification',
        'This is an immediate test notification',
        notificationDetails,
      );
      debugPrint('✅ Immediate test notification shown');
    } catch (e) {
      debugPrint('❌ Error showing test notification: $e');
    }
  }

  void dispose() {
    _messageSubscription?.cancel();
    _initialized = false;
  }
}
