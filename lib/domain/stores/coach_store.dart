import 'package:mobx/mobx.dart';
import 'package:injectable/injectable.dart';
import '../entities/message.dart';
import 'package:intl/intl.dart';

part 'coach_store.g.dart';

@singleton
class CoachStore = _CoachStore with _$CoachStore;

abstract class _CoachStore with Store {
  @observable
  ObservableList<Message> messages = ObservableList<Message>.of([
    Message(
      id: 1,
      type: "ai",
      text:
          "Hi! I'm your AI productivity coach. How can I help you achieve your goals today?",
      time: "9:00 AM",
    ),
    Message(
      id: 2,
      type: "user",
      text: "I'm feeling overwhelmed with my tasks",
      time: "9:02 AM",
    ),
    Message(
      id: 3,
      type: "ai",
      text:
          "I understand. Let's break things down together. What's the most important task you need to complete today?",
      time: "9:02 AM",
    ),
  ]);

  @action
  void sendMessage(String text) {
    if (text.trim().isEmpty) return;

    final now = DateTime.now();
    final timeStr = DateFormat('h:mm a').format(now);

    messages.add(
      Message(id: messages.length + 1, type: "user", text: text, time: timeStr),
    );

    // Simulate AI response
    Future.delayed(const Duration(seconds: 1), () {
      messages.add(
        Message(
          id: messages.length + 2,
          type: "ai",
          text: "That's a great question! Let me help you with that...",
          time: DateFormat('h:mm a').format(DateTime.now()),
        ),
      );
    });
  }
}
