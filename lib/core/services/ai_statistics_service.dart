import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';
import 'ai_service.dart';
import '../../domain/entities/task.dart';
import '../../domain/entities/task_status.dart';
import '../../domain/entities/ai_chat_message.dart';

/// Service for AI-powered statistics analysis
/// Provides insights and analysis based on task data
@singleton
class AiStatisticsService {
  final AiService _aiService;

  AiStatisticsService(this._aiService);

  static const String _systemPrompt = '''
You are a data analysis assistant specializing in productivity and task management statistics.
Your role is to:
- Analyze task completion patterns
- Identify productivity trends
- Provide actionable insights
- Be concise and data-driven
- Use clear, professional language
- Focus on actionable recommendations
''';

  /// Analyzes task statistics and provides insights
  ///
  /// [tasks] - List of all tasks to analyze
  /// [dateRange] - Optional date range for analysis
  /// Returns AI-generated insights about productivity patterns
  Future<String> analyzeStatistics({
    required List<Task> tasks,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    // Filter tasks by date range if provided
    List<Task> filteredTasks = tasks;
    if (startDate != null || endDate != null) {
      filteredTasks = tasks.where((task) {
        if (task.createdAt == null) return false;
        final taskDate = task.createdAt!;
        if (startDate != null && taskDate.isBefore(startDate)) return false;
        if (endDate != null && taskDate.isAfter(endDate)) return false;
        return true;
      }).toList();
    }

    // Calculate statistics
    final totalTasks = filteredTasks.length;
    final completedTasks = filteredTasks
        .where((t) => t.status == TaskStatus.completed)
        .length;
    final inProgressTasks = filteredTasks
        .where((t) => t.status == TaskStatus.inProgress)
        .length;
    final plannedTasks = filteredTasks.where((t) => t.isPlanned).length;
    final unplannedTasks = filteredTasks.where((t) => t.isUnplanned).length;

    final highPriorityTasks = filteredTasks
        .where((t) => t.priority == 'high')
        .length;
    final mediumPriorityTasks = filteredTasks
        .where((t) => t.priority == 'medium')
        .length;
    final lowPriorityTasks = filteredTasks
        .where((t) => t.priority == 'low')
        .length;

    final completionRate = totalTasks > 0
        ? (completedTasks / totalTasks * 100).round()
        : 0;

    final totalEstimatedMinutes = filteredTasks
        .where((t) => t.estimate != null)
        .fold<int>(0, (sum, task) => sum + (task.estimate ?? 0));

    final completedEstimatedMinutes = filteredTasks
        .where((t) => t.status == TaskStatus.completed && t.estimate != null)
        .fold<int>(0, (sum, task) => sum + (task.estimate ?? 0));

    // Build context for AI
    final dateRangeStr = startDate != null && endDate != null
        ? 'from ${DateFormat('MMM d').format(startDate)} to ${DateFormat('MMM d').format(endDate)}'
        : 'overall';

    final prompt =
        '''
Analyze the following task statistics and provide insights:

Period: $dateRangeStr
Total Tasks: $totalTasks
Completed: $completedTasks ($completionRate%)
In Progress: $inProgressTasks
Planned: $plannedTasks
Unplanned: $unplannedTasks

Priority Distribution:
- High: $highPriorityTasks
- Medium: $mediumPriorityTasks
- Low: $lowPriorityTasks

Time Estimates:
- Total Estimated: ${totalEstimatedMinutes ~/ 60}h ${totalEstimatedMinutes % 60}m
- Completed Estimated: ${completedEstimatedMinutes ~/ 60}h ${completedEstimatedMinutes % 60}m

Provide 3-5 key insights and actionable recommendations based on these statistics. Be specific and helpful.
''';

    return await _aiService.chatCompletion(
      messages: [AiChatMessage.user(prompt)],
      systemPrompt: _systemPrompt,
      temperature: 0.6, // More analytical, less creative
      maxTokens: 500,
    );
  }

  /// Generates a weekly report summary
  Future<String> generateWeeklyReport({
    required List<Task> tasks,
    required DateTime weekStart,
    required DateTime weekEnd,
  }) async {
    final weekTasks = tasks.where((task) {
      if (task.createdAt == null) return false;
      final taskDate = task.createdAt!;
      return !taskDate.isBefore(weekStart) && !taskDate.isAfter(weekEnd);
    }).toList();

    final completed = weekTasks
        .where((t) => t.status == TaskStatus.completed)
        .length;
    final total = weekTasks.length;
    final completionRate = total > 0 ? (completed / total * 100).round() : 0;

    final prompt =
        '''
Generate a weekly productivity report for the week of ${DateFormat('MMM d').format(weekStart)} to ${DateFormat('MMM d').format(weekEnd)}.

Statistics:
- Total Tasks: $total
- Completed: $completed ($completionRate%)
- Tasks in Progress: ${weekTasks.where((t) => t.status == TaskStatus.inProgress).length}

Create a brief, encouraging weekly summary (2-3 paragraphs) highlighting achievements and areas for improvement.
''';

    return await _aiService.chatCompletion(
      messages: [AiChatMessage.user(prompt)],
      systemPrompt: _systemPrompt,
      temperature: 0.7,
      maxTokens: 400,
    );
  }
}
