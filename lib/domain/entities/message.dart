class Message {
  final int id;
  final String type; // 'user' or 'ai'
  final String text;
  final String time;
  final TaskSuggestion? taskSuggestion; // Optional task creation suggestion

  Message({
    required this.id,
    required this.type,
    required this.text,
    required this.time,
    this.taskSuggestion,
  });
}

class TaskSuggestion {
  final String title;
  final String? description;
  final String priority; // 'low', 'medium', 'high'
  final int? estimateMinutes;

  TaskSuggestion({
    required this.title,
    this.description,
    this.priority = 'medium',
    this.estimateMinutes,
  });
}

