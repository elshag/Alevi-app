import 'package:injectable/injectable.dart';
import 'ai_service.dart';
import '../../domain/entities/message.dart';

/// Service for AI-powered chat functionality
/// Handles conversational interactions with AI coach
@singleton
class AiChatService {
  final AiService _aiService;

  AiChatService(this._aiService);

  static const String _systemPrompt = '''
You are a helpful and empathetic productivity coach AI assistant. Your role is to:
- Provide motivational and supportive guidance
- Help users with task management and productivity
- Offer practical advice for overcoming overwhelm
- Be concise, friendly, and actionable in your responses
- Use a warm, encouraging tone
- Keep responses under 200 words when possible

IMPORTANT: When a user wants to create a task, detect their intent and respond with:
1. A helpful response acknowledging the task
2. At the END of your response, add a special flag in this exact format:
   [TASK_CREATE:title="Task Title"|description="Optional description"|priority="low|medium|high"|estimate="minutes"]

Example: "I'll help you create that task! [TASK_CREATE:title="Review project proposal"|priority="high"|estimate="30"]"

Only add the flag when the user explicitly wants to create a task or mentions something they need to do.
''';

  /// Sends a chat message and gets AI response
  /// 
  /// [userMessage] - The user's message
  /// [conversationHistory] - Previous messages in the conversation (optional)
  /// Returns a map with 'response' (the AI text) and optional 'taskSuggestion' if task creation was detected
  Future<Map<String, dynamic>> sendMessage(
    String userMessage, {
    List<Map<String, String>>? conversationHistory,
  }) async {
    final messages = <Map<String, String>>[];

    // Add conversation history if provided
    if (conversationHistory != null && conversationHistory.isNotEmpty) {
      messages.addAll(conversationHistory);
    }

    // Add current user message
    messages.add({
      'role': 'user',
      'content': userMessage,
    });

    final response = await _aiService.chatCompletion(
      messages: messages,
      systemPrompt: _systemPrompt,
      temperature: 0.8, // Slightly more creative for chat
      maxTokens: 300,
    );

    // Parse task creation flag from response
    final taskSuggestion = _parseTaskSuggestion(response);
    final cleanResponse = _removeTaskFlag(response);

    return {
      'response': cleanResponse,
      'taskSuggestion': taskSuggestion,
    };
  }

  /// Parses task creation flag from AI response
  TaskSuggestion? _parseTaskSuggestion(String response) {
    final regex = RegExp(r'\[TASK_CREATE:(.+?)\]');
    final match = regex.firstMatch(response);
    if (match == null) return null;

    final params = match.group(1)!;
    String? title;
    String? description;
    String priority = 'medium';
    int? estimateMinutes;

    // Parse parameters
    final paramRegex = RegExp(r'(\w+)="([^"]*)"');
    for (final paramMatch in paramRegex.allMatches(params)) {
      final key = paramMatch.group(1)!;
      final value = paramMatch.group(2)!;

      switch (key) {
        case 'title':
          title = value;
          break;
        case 'description':
          description = value.isEmpty ? null : value;
          break;
        case 'priority':
          priority = value.toLowerCase();
          break;
        case 'estimate':
          estimateMinutes = int.tryParse(value);
          break;
      }
    }

    if (title == null || title.isEmpty) return null;

    return TaskSuggestion(
      title: title,
      description: description,
      priority: priority,
      estimateMinutes: estimateMinutes,
    );
  }

  /// Removes task creation flag from response text
  String _removeTaskFlag(String response) {
    return response.replaceAll(RegExp(r'\[TASK_CREATE:[^\]]+\]'), '').trim();
  }

  /// Gets a personalized greeting based on user context
  Future<String> getGreeting({
    String? userName,
    int? completedTasksToday,
    int? totalTasksToday,
  }) async {
    final context = StringBuffer();
    if (userName != null) {
      context.write('The user\'s name is $userName. ');
    }
    if (completedTasksToday != null && totalTasksToday != null) {
      final progress = (completedTasksToday / totalTasksToday * 100).round();
      context.write('They have completed $completedTasksToday out of $totalTasksToday tasks today ($progress% progress). ');
    }

    final prompt = context.isEmpty
        ? 'Give a warm, encouraging greeting to the user.'
        : 'Give a warm, encouraging greeting to the user. $context';

    return await _aiService.chatCompletion(
      messages: [
        {'role': 'user', 'content': prompt}
      ],
      systemPrompt: _systemPrompt,
      temperature: 0.9,
      maxTokens: 150,
    );
  }
}
