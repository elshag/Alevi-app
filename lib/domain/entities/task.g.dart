// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Task _$TaskFromJson(Map<String, dynamic> json) => Task(
  id: json['id'] as String,
  title: json['title'] as String,
  description: json['description'] as String?,
  completed: json['completed'] as bool? ?? false,
  priority: json['priority'] as String? ?? 'medium',
  timeEstimateMinutes: (json['timeEstimateMinutes'] as num).toInt(),
  dueDate: Task._dateTimeFromJson(json['dueDate'] as String?),
  reminder: Task._dateTimeFromJson(json['reminder'] as String?),
  createdAt: Task._dateTimeFromJson(json['createdAt'] as String?),
  updatedAt: Task._dateTimeFromJson(json['updatedAt'] as String?),
  startedAt: Task._dateTimeFromJson(json['startedAt'] as String?),
  extendedMinutes: (json['extendedMinutes'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$TaskToJson(Task instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'description': instance.description,
  'completed': instance.completed,
  'priority': instance.priority,
  'timeEstimateMinutes': instance.timeEstimateMinutes,
  'dueDate': Task._dateTimeToJson(instance.dueDate),
  'reminder': Task._dateTimeToJson(instance.reminder),
  'createdAt': Task._dateTimeToJson(instance.createdAt),
  'updatedAt': Task._dateTimeToJson(instance.updatedAt),
  'startedAt': Task._dateTimeToJson(instance.startedAt),
  'extendedMinutes': instance.extendedMinutes,
};
