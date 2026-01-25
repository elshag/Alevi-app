import 'package:json_annotation/json_annotation.dart';
import 'task_status.dart';

part 'task.g.dart';

@JsonSerializable()
class Task {
  final String id;
  final String title;
  final String? description;
  
  @JsonKey(fromJson: _statusFromJson, toJson: _statusToJson)
  final TaskStatus status;
  
  final String priority;
  final int? estimate;
  
  @JsonKey(fromJson: _plannedBlockFromJson, toJson: _plannedBlockToJson)
  final PlannedBlock? plannedBlock;
  
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime? startTime;
  
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime? endTime;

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

  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime? plannedForDate;

  final int extendedMinutes;

  Task({
    required this.id,
    required this.title,
    this.description,
    this.status = TaskStatus.todo,
    this.priority = 'medium',
    this.estimate,
    this.plannedBlock,
    this.startTime,
    this.endTime,
    this.dueDate,
    this.reminder,
    this.createdAt,
    this.updatedAt,
    this.startedAt,
    this.plannedForDate,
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

  // JSON conversion helpers for enums
  static TaskStatus _statusFromJson(dynamic json) {
    if (json is String) {
      return TaskStatus.values.firstWhere(
        (e) => e.name == json.replaceAll('_', '') || 
               _getStatusJsonValue(e) == json,
        orElse: () => TaskStatus.todo,
      );
    }
    return TaskStatus.todo;
  }

  static String _statusToJson(TaskStatus status) {
    return _getStatusJsonValue(status);
  }

  static String _getStatusJsonValue(TaskStatus status) {
    switch (status) {
      case TaskStatus.todo:
        return 'todo';
      case TaskStatus.planned:
        return 'planned';
      case TaskStatus.inProgress:
        return 'in_progress';
      case TaskStatus.completed:
        return 'completed';
      case TaskStatus.partial:
        return 'partial';
    }
  }

  // Public methods for external use
  static TaskStatus statusFromJson(dynamic json) => _statusFromJson(json);
  static String statusToJson(TaskStatus status) => _statusToJson(status);

  static PlannedBlock? _plannedBlockFromJson(dynamic json) {
    if (json == null) return null;
    if (json is String) {
      return PlannedBlock.values.firstWhere(
        (e) => e.name == json,
        orElse: () => PlannedBlock.morning,
      );
    }
    return null;
  }

  static String? _plannedBlockToJson(PlannedBlock? block) {
    if (block == null) return null;
    return block.name;
  }

  static PlannedBlock? plannedBlockFromJson(dynamic json) => _plannedBlockFromJson(json);
  static String? plannedBlockToJson(PlannedBlock? block) => _plannedBlockToJson(block);

  Task copyWith({
    String? id,
    String? title,
    String? description,
    TaskStatus? status,
    String? priority,
    int? estimate,
    PlannedBlock? plannedBlock,
    DateTime? startTime,
    DateTime? endTime,
    DateTime? dueDate,
    DateTime? reminder,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? startedAt,
    bool clearStartedAt = false,
    DateTime? plannedForDate,
    bool clearPlannedForDate = false,
    int? extendedMinutes,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      status: status ?? this.status,
      priority: priority ?? this.priority,
      estimate: estimate ?? this.estimate,
      plannedBlock: plannedBlock ?? this.plannedBlock,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      dueDate: dueDate ?? this.dueDate,
      reminder: reminder ?? this.reminder,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      startedAt: clearStartedAt ? null : (startedAt ?? this.startedAt),
      plannedForDate: clearPlannedForDate ? null : (plannedForDate ?? this.plannedForDate),
      extendedMinutes: extendedMinutes ?? this.extendedMinutes,
    );
  }

  // Computed properties for backward compatibility
  bool get completed => status == TaskStatus.completed;
  
  int get timeEstimateMinutes => estimate ?? 0;
  
  int get totalTimeMinutes => (estimate ?? 0) + extendedMinutes;
  
  bool get isUnplanned => status == TaskStatus.todo && plannedBlock == null;
  
  bool get isPlanned => status == TaskStatus.planned || (status == TaskStatus.todo && plannedBlock != null);
  
  bool get isInProgress => status == TaskStatus.inProgress;
}
