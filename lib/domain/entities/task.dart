import 'package:json_annotation/json_annotation.dart';

part 'task.g.dart';

@JsonSerializable()
class Task {
  final String id;
  final String title;
  final String? description;
  final bool completed;
  final String priority;
  final int timeEstimateMinutes;

  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime? dueDate;

  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime? reminder;

  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime? createdAt;

  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime? updatedAt;

  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime? startedAt;

  final int extendedMinutes;

  Task({
    required this.id,
    required this.title,
    this.description,
    this.completed = false,
    this.priority = 'medium',
    required this.timeEstimateMinutes,
    this.dueDate,
    this.reminder,
    this.createdAt,
    this.updatedAt,
    this.startedAt,
    this.extendedMinutes = 0,
  });

  factory Task.fromJson(Map<String, dynamic> json) => _$TaskFromJson(json);
  Map<String, dynamic> toJson() => _$TaskToJson(this);

  static DateTime? _dateTimeFromJson(String? date) {
    if (date == null) return null;
    return DateTime.parse(date);
  }

  static String? _dateTimeToJson(DateTime? date) {
    return date?.toIso8601String();
  }

  Task copyWith({
    String? id,
    String? title,
    String? description,
    bool? completed,
    String? priority,
    int? timeEstimateMinutes,
    DateTime? dueDate,
    DateTime? reminder,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? startedAt,
    int? extendedMinutes,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      completed: completed ?? this.completed,
      priority: priority ?? this.priority,
      timeEstimateMinutes: timeEstimateMinutes ?? this.timeEstimateMinutes,
      dueDate: dueDate ?? this.dueDate,
      reminder: reminder ?? this.reminder,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      startedAt: startedAt ?? this.startedAt,
      extendedMinutes: extendedMinutes ?? this.extendedMinutes,
    );
  }

  int get totalTimeMinutes => timeEstimateMinutes + extendedMinutes;
}
