import 'package:freezed_annotation/freezed_annotation.dart';

part 'ai_chat_message.freezed.dart';
part 'ai_chat_message.g.dart';

@freezed
class AiChatMessage with _$AiChatMessage {
  const factory AiChatMessage({required String role, required String content}) =
      _AiChatMessage;

  const AiChatMessage._();

  factory AiChatMessage.system(String content) =>
      AiChatMessage(role: 'system', content: content);

  factory AiChatMessage.user(String content) =>
      AiChatMessage(role: 'user', content: content);

  factory AiChatMessage.assistant(String content) =>
      AiChatMessage(role: 'assistant', content: content);

  factory AiChatMessage.fromJson(Map<String, dynamic> json) =>
      _$AiChatMessageFromJson(json);
}
