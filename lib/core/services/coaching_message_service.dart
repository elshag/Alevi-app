import 'package:injectable/injectable.dart';

@singleton
class CoachingMessageService {
  CoachingNotificationMessage getMessage({
    required double percentage,
    required int minutesLeft,
    required String taskTitle,
  }) {
    if (percentage >= 1.0) {
      // 100% - Time is up
      return CoachingNotificationMessage(
        title: 'Time is up',
        body: 'Mark progress or continue? Progress is important, not perfection.',
        actions: [
          NotificationAction.markDone,
          NotificationAction.extend5,
          NotificationAction.extend10,
          NotificationAction.markPartialProgress,
        ],
      );
    } else if (percentage >= 0.95) {
      // 95% - Almost there
      final message = _get95PercentMessage(minutesLeft);
      return CoachingNotificationMessage(
        title: '$minutesLeft ${minutesLeft == 1 ? 'minute' : 'minutes'} left',
        body: message,
        actions: [
          NotificationAction.extend5,
          NotificationAction.extend10,
          NotificationAction.markDone,
        ],
      );
    } else if (percentage >= 0.80) {
      return CoachingNotificationMessage(
        title: "You're almost done",
        body: 'Stay focused. You\'ve got this.',
        actions: [],
      );
    } else {
      return CoachingNotificationMessage(
        title: 'Keep going',
        body: 'You\'re making progress on "$taskTitle".',
        actions: [],
      );
    }
  }

  String _get95PercentMessage(int minutesLeft) {
    final messages = [
      "What's your next step?",
      "Almost there. How do you want to proceed?",
      "You're doing great. Want a few more minutes?",
    ];
    return messages[minutesLeft % messages.length];
  }
}

class CoachingNotificationMessage {
  final String title;
  final String body;
  final List<NotificationAction> actions;

  CoachingNotificationMessage({
    required this.title,
    required this.body,
    required this.actions,
  });
}

enum NotificationAction {
  markDone,
  extend5,
  extend10,
  extend15,
  markPartialProgress,
}

extension NotificationActionExtension on NotificationAction {
  String get id {
    switch (this) {
      case NotificationAction.markDone:
        return 'mark_done';
      case NotificationAction.extend5:
        return 'extend_5';
      case NotificationAction.extend10:
        return 'extend_10';
      case NotificationAction.extend15:
        return 'extend_15';
      case NotificationAction.markPartialProgress:
        return 'mark_partial';
    }
  }

  String get label {
    switch (this) {
      case NotificationAction.markDone:
        return 'Mark Done';
      case NotificationAction.extend5:
        return 'Extend 5 min';
      case NotificationAction.extend10:
        return 'Extend 10 min';
      case NotificationAction.extend15:
        return 'Extend 15 min';
      case NotificationAction.markPartialProgress:
        return 'Partial Progress';
    }
  }

  static NotificationAction? fromId(String id) {
    for (var action in NotificationAction.values) {
      if (action.id == id) {
        return action;
      }
    }
    return null;
  }
}

