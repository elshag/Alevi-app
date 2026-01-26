import 'package:injectable/injectable.dart';
import 'package:flutter/foundation.dart';
import 'ai_service.dart';
import '../../domain/entities/focus_session.dart';

@singleton
class AiFocusService {
  final AiService _aiService;

  AiFocusService(this._aiService);

  static const String _systemPrompt = '''
You are a productivity and focus coach AI assistant.
Your role is to:
- Compare what the user intended to do vs what they actually did
- Assess productivity clearly: "Yes, you were productive" or "Partially productive" or "No, you were not as productive"
- Provide specific, actionable suggestions for improvement
- Be honest, direct, and helpful
- Keep responses to 4-5 sentences
- Always end with a concrete suggestion for how to be more productive next time
- Format: Start with assessment, then explanation, then actionable advice
''';
  Future<String> assessProductivity({
    required String intention,
    required String reflection,
    required int durationSeconds,
  }) async {
    if (reflection.trim().isEmpty) {
      return 'Please share what you did during this focus session to get an assessment.';
    }

    final durationMinutes = durationSeconds ~/ 60;
    final completedFullSession = durationSeconds >= 25 * 60;

    final prompt = '''
Analyze this focus session and provide a clear productivity assessment.

PLANNED to do: "$intention"
ACTUALLY did: "$reflection"
Duration: $durationMinutes minutes
Completed full session: $completedFullSession

Provide your assessment in this format:

1. **Productivity verdict**: Start with "Yes, you were productive" OR "Partially productive" OR "No, you were not as productive as planned"

2. **Explanation**: Compare what they planned vs what they did. Be specific about what was achieved or missed.

3. **Actionable advice**: Give 1-2 concrete suggestions for how to be more productive next time. Be specific and helpful.

Example format:
"Yes, you were productive! You completed [specific achievement]. To be even more productive next time, try [specific suggestion]."

Be direct, honest, and helpful. Focus on actionable improvements.
''';

    try {
      debugPrint('📤 Sending productivity assessment request to AI...');
      final response = await _aiService.chatCompletion(
        messages: [
          {'role': 'user', 'content': prompt}
        ],
        systemPrompt: _systemPrompt,
        temperature: 0.7,
        maxTokens: 300,
      );
      debugPrint('📥 Received AI response: ${response.substring(0, response.length > 100 ? 100 : response.length)}...');
      return response;
    } catch (e, stackTrace) {
      debugPrint('❌ Error assessing productivity: $e');
      debugPrint('Stack trace: $stackTrace');
      // Fallback message
      return _getFallbackAssessment(intention, reflection, durationMinutes);
    }
  }

  /// Generates a motivational message to start a focus session
  Future<String> generateMotivationMessage(String intention) async {
    final prompt = '''
The user is about to start a 25-minute focus session with this intention: "$intention"

Provide a brief, motivating message (1-2 sentences) to encourage them.
Be energetic and supportive.
''';

    try {
      return await _aiService.chatCompletion(
        messages: [
          {'role': 'user', 'content': prompt}
        ],
        systemPrompt: _systemPrompt,
        temperature: 0.9,
        maxTokens: 100,
      );
    } catch (e) {
      debugPrint('Error generating motivation message: $e');
      return 'You\'ve got this! Stay focused and make progress on "$intention".';
    }
  }

  Future<String> analyzeFocusPatterns({
    required List<FocusSession> sessions,
  }) async {
    if (sessions.isEmpty) {
      return 'Start your first focus session to see insights!';
    }

    final totalSessions = sessions.length;
    final totalMinutes = sessions.fold<int>(
      0,
      (sum, session) => sum + (session.durationSeconds ~/ 60),
    );
    final sessionsWithReflection = sessions
        .where((s) => s.reflection != null && s.reflection!.isNotEmpty)
        .length;

    final recentIntentions = sessions
        .take(5)
        .map((s) => s.intention)
        .toList();

    final prompt = '''
Analyze these focus session patterns and provide insights:

Total sessions: $totalSessions
Total focus time: $totalMinutes minutes
Sessions with reflection: $sessionsWithReflection

Recent focus intentions:
${recentIntentions.asMap().entries.map((e) => '${e.key + 1}. ${e.value}').join('\n')}

Provide 2-3 insights about:
1. Focus patterns and consistency
2. Areas of strength
3. Suggestions for improvement

Be encouraging and actionable.
''';

    try {
      return await _aiService.chatCompletion(
        messages: [
          {'role': 'user', 'content': prompt}
        ],
        systemPrompt: _systemPrompt,
        temperature: 0.7,
        maxTokens: 250,
      );
    } catch (e) {
      debugPrint('Error analyzing focus patterns: $e');
      return 'Keep up the great work with your focus sessions!';
    }
  }

  String _getFallbackAssessment(String intention, String reflection, int minutes) {
    // Simple comparison for fallback
    final intentionLower = intention.toLowerCase();
    final reflectionLower = reflection.toLowerCase();
    
    // Check if reflection mentions key words from intention
    final intentionWords = intentionLower.split(' ');
    final matches = intentionWords.where((word) => 
      word.length > 3 && reflectionLower.contains(word)
    ).length;
    
    final matchRatio = intentionWords.isNotEmpty 
        ? matches / intentionWords.length 
        : 0.0;
    
    if (matchRatio >= 0.5) {
      return 'Yes, you were productive! You completed your $minutes-minute focus session and worked on "$intention". You achieved your goal. Great job staying focused!';
    } else if (matchRatio > 0.2) {
      return 'Partially productive. You spent $minutes minutes focused, but it seems you didn\'t fully complete what you planned ("$intention"). That\'s okay - every focused moment counts. Try to align better next time.';
    } else {
      return 'You focused for $minutes minutes, but it looks like you didn\'t work on what you planned ("$intention"). Consider setting a clearer intention or removing distractions next time.';
    }
  }
}
