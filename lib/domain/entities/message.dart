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

  Map<String, dynamic> toJson() => {
    'id': id,
    'type': type,
    'text': text,
    'time': time,
    if (taskSuggestion != null) 'taskSuggestion': taskSuggestion!.toJson(),
  };

  static Message fromJson(Map<String, dynamic> json) {
    return Message(
      id: json['id'] as int,
      type: json['type'] as String,
      text: json['text'] as String,
      time: json['time'] as String,
      taskSuggestion: json['taskSuggestion'] != null
          ? TaskSuggestion.fromJson(
              json['taskSuggestion'] as Map<String, dynamic>,
            )
          : null,
    );
  }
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

  Map<String, dynamic> toJson() => {
    'title': title,
    'description': description,
    'priority': priority,
    'estimateMinutes': estimateMinutes,
  };

  static TaskSuggestion fromJson(Map<String, dynamic> json) {
    return TaskSuggestion(
      title: json['title'] as String,
      description: json['description'] as String?,
      priority: json['priority'] as String? ?? 'medium',
      estimateMinutes: json['estimateMinutes'] as int?,
    );
  }
}
