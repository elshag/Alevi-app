import 'package:injectable/injectable.dart';
import 'ai_service.dart';
import '../../domain/entities/task.dart';
import '../../domain/entities/ai_chat_message.dart';

/// Service for AI-powered task creation
/// Helps users create well-structured, beautiful tasks using AI
@singleton
class AiTaskCreationService {
  final AiService _aiService;

  AiTaskCreationService(this._aiService);

  static const String _systemPrompt = '''
You are a task management assistant that helps users create well-structured, actionable tasks.
Your role is to:
- Break down vague requests into specific, actionable tasks
- Suggest appropriate priorities (high, medium, low)
- Estimate realistic time requirements
- Create clear, concise task titles and descriptions
- Suggest relevant subtasks when appropriate
- Format responses as JSON when requested

Always prioritize clarity and actionability.
''';

  /// Creates a task from a natural language description
  ///
  /// [userInput] - Natural language description of what the user wants to do
  /// [existingTasks] - Optional list of existing tasks for context
  /// Returns a structured task suggestion
  Future<TaskSuggestion> createTaskFromDescription(
    String userInput, {
    List<Task>? existingTasks,
  }) async {
    final context = existingTasks != null && existingTasks.isNotEmpty
        ? 'The user already has ${existingTasks.length} existing tasks. '
        : '';

    final prompt =
        '''
$context
User wants to create a task from this description: "$userInput"

Analyze this request and create a well-structured task. Consider:
1. What is the core action needed?
2. What priority level is appropriate? (high, medium, low)
3. How much time will this realistically take? (in minutes)
4. What would be a clear, actionable title?
5. What additional details or description would be helpful?

Respond in JSON format with this structure:
{
  "title": "Clear, actionable task title",
  "description": "Detailed description or null",
  "priority": "high|medium|low",
  "estimate": number (minutes),
  "suggestedSubtasks": ["subtask1", "subtask2"] or null
}
''';

    final response = await _aiService.chatCompletion(
      messages: [AiChatMessage.user(prompt)],
      systemPrompt: _systemPrompt,
      temperature: 0.7,
      maxTokens: 500,
    );

    return _parseTaskSuggestion(response, userInput);
  }

  /// Creates multiple tasks from a complex description
  /// Useful for breaking down large projects into smaller tasks
  Future<List<TaskSuggestion>> createMultipleTasksFromDescription(
    String userInput, {
    int? maxTasks,
  }) async {
    final maxTasksStr = maxTasks != null ? ' (maximum $maxTasks tasks)' : '';

    final prompt =
        '''
The user wants to break down this into multiple tasks$maxTasksStr: "$userInput"

Analyze this request and create a list of well-structured, actionable tasks that together accomplish the goal.
Each task should be:
- Specific and actionable
- Have an appropriate priority
- Have a realistic time estimate
- Be ordered logically

Respond in JSON format with this structure:
{
  "tasks": [
    {
      "title": "Task title",
      "description": "Description or null",
      "priority": "high|medium|low",
      "estimate": number (minutes),
      "order": number
    }
  ]
}
''';

    final response = await _aiService.chatCompletion(
      messages: [AiChatMessage.user(prompt)],
      systemPrompt: _systemPrompt,
      temperature: 0.7,
      maxTokens: 1000,
    );

    return _parseMultipleTaskSuggestions(response);
  }

  Future<TaskSuggestion> enhanceTask(Task task) async {
    final prompt =
        '''
Enhance this existing task to make it more actionable and well-structured:

Current Task:
- Title: ${task.title}
- Description: ${task.description ?? 'None'}
- Priority: ${task.priority}
- Estimate: ${task.estimate ?? 'Not set'} minutes
- Status: ${task.status.name}

Suggest improvements for:
1. A clearer, more actionable title
2. A helpful description (if missing or vague)
3. Appropriate priority level
4. Realistic time estimate
5. Any suggested subtasks

Respond in JSON format with this structure:
{
  "title": "Enhanced title",
  "description": "Enhanced description or null",
  "priority": "high|medium|low",
  "estimate": number (minutes),
  "suggestedSubtasks": ["subtask1", "subtask2"] or null,
  "improvements": ["improvement1", "improvement2"]
}
''';

    final response = await _aiService.chatCompletion(
      messages: [AiChatMessage.user(prompt)],
      systemPrompt: _systemPrompt,
      temperature: 0.6,
      maxTokens: 500,
    );

    return _parseTaskSuggestion(response, task.title);
  }

  TaskSuggestion _parseTaskSuggestion(String response, String fallbackTitle) {
    try {
      final jsonMatch = RegExp(r'\{[^}]+\}').firstMatch(response);
      if (jsonMatch != null) {
        final jsonStr = jsonMatch.group(0)!;

        final titleMatch = RegExp(
          r'"title"\s*:\s*"([^"]+)"',
        ).firstMatch(jsonStr);
        final descMatch = RegExp(
          r'"description"\s*:\s*"([^"]*)"',
        ).firstMatch(jsonStr);
        final priorityMatch = RegExp(
          r'"priority"\s*:\s*"([^"]+)"',
        ).firstMatch(jsonStr);
        final estimateMatch = RegExp(
          r'"estimate"\s*:\s*(\d+)',
        ).firstMatch(jsonStr);

        return TaskSuggestion(
          title: titleMatch?.group(1) ?? fallbackTitle,
          description: descMatch?.group(1),
          priority: _parsePriority(priorityMatch?.group(1)),
          estimate: estimateMatch != null
              ? int.tryParse(estimateMatch.group(1)!)
              : null,
        );
      }
    } catch (e) {}

    return TaskSuggestion(
      title: fallbackTitle,
      description: response.length > 100
          ? response.substring(0, 100)
          : response,
      priority: 'medium',
      estimate: 60,
    );
  }

  List<TaskSuggestion> _parseMultipleTaskSuggestions(String response) {
    final suggestions = <TaskSuggestion>[];

    try {
      final taskMatches = RegExp(r'\{"title"[^}]+\}').allMatches(response);
      for (final match in taskMatches) {
        final taskJson = match.group(0)!;
        final titleMatch = RegExp(
          r'"title"\s*:\s*"([^"]+)"',
        ).firstMatch(taskJson);
        final priorityMatch = RegExp(
          r'"priority"\s*:\s*"([^"]+)"',
        ).firstMatch(taskJson);
        final estimateMatch = RegExp(
          r'"estimate"\s*:\s*(\d+)',
        ).firstMatch(taskJson);

        if (titleMatch != null) {
          suggestions.add(
            TaskSuggestion(
              title: titleMatch.group(1)!,
              priority: _parsePriority(priorityMatch?.group(1)),
              estimate: estimateMatch != null
                  ? int.tryParse(estimateMatch.group(1)!)
                  : null,
            ),
          );
        }
      }
    } catch (e) {}

    if (suggestions.isEmpty) {
      suggestions.add(
        TaskSuggestion(
          title: 'Task from AI',
          description: response,
          priority: 'medium',
          estimate: 60,
        ),
      );
    }

    return suggestions;
  }

  String _parsePriority(String? priorityStr) {
    if (priorityStr == null) return 'medium';
    final lower = priorityStr.toLowerCase();
    if (lower.contains('high')) return 'high';
    if (lower.contains('low')) return 'low';
    return 'medium';
  }
}

class TaskSuggestion {
  final String title;
  final String? description;
  final String priority;
  final int? estimate;
  final List<String>? suggestedSubtasks;

  TaskSuggestion({
    required this.title,
    this.description,
    required this.priority,
    this.estimate,
    this.suggestedSubtasks,
  });

  Map<String, dynamic> toJson() => {
    'title': title,
    'description': description,
    'priority': priority,
    'estimate': estimate,
    'suggestedSubtasks': suggestedSubtasks,
  };
}
