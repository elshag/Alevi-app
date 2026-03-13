import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/entities/message.dart';

/// Persists the last 5 coach chat messages so conversation survives app restarts.
@singleton
class CoachConversationPersistenceService {
  static const _key = 'coach_conversation_last_5';
  static const int maxMessages = 5;

  Future<SharedPreferences> get _prefs async =>
      await SharedPreferences.getInstance();

  /// Loads the last [maxMessages] stored messages, or empty list if none.
  Future<List<Message>> load() async {
    final prefs = await _prefs;
    final jsonStr = prefs.getString(_key);
    if (jsonStr == null || jsonStr.isEmpty) return [];

    try {
      final list = jsonDecode(jsonStr) as List<dynamic>;
      return list
          .map((e) => Message.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  /// Saves the last [maxMessages] messages (keeps only the most recent).
  Future<void> save(List<Message> messages) async {
    final toSave = messages.length > maxMessages
        ? messages.sublist(messages.length - maxMessages)
        : messages;
    final prefs = await _prefs;
    final list = toSave.map((m) => m.toJson()).toList();
    await prefs.setString(_key, jsonEncode(list));
  }
}
