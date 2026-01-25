// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Task _$TaskFromJson(Map<String, dynamic> json) => Task(
  id: json['id'] as String,
  title: json['title'] as String,
  description: json['description'] as String?,
  status: json['status'] == null
      ? TaskStatus.todo
      : Task._statusFromJson(json['status']),
  priority: json['priority'] as String? ?? 'medium',
  estimate: (json['estimate'] as num?)?.toInt(),
  plannedBlock: Task._plannedBlockFromJson(json['plannedBlock']),
  startTime: Task._dateTimeFromJson(json['startTime'] as String?),
  endTime: Task._dateTimeFromJson(json['endTime'] as String?),
  dueDate: Task._dateTimeFromJson(json['dueDate'] as String?),
  reminder: Task._dateTimeFromJson(json['reminder'] as String?),
  createdAt: Task._dateTimeFromJson(json['createdAt'] as String?),
  updatedAt: Task._dateTimeFromJson(json['updatedAt'] as String?),
  startedAt: Task._dateTimeFromJson(json['startedAt'] as String?),
  plannedForDate: Task._dateTimeFromJson(json['plannedForDate'] as String?),
  extendedMinutes: (json['extendedMinutes'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$TaskToJson(Task instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'description': instance.description,
  'status': Task._statusToJson(instance.status),
  'priority': instance.priority,
  'estimate': instance.estimate,
  'plannedBlock': Task._plannedBlockToJson(instance.plannedBlock),
  'startTime': Task._dateTimeToJson(instance.startTime),
  'endTime': Task._dateTimeToJson(instance.endTime),
  'dueDate': Task._dateTimeToJson(instance.dueDate),
  'reminder': Task._dateTimeToJson(instance.reminder),
  'createdAt': Task._dateTimeToJson(instance.createdAt),
  'updatedAt': Task._dateTimeToJson(instance.updatedAt),
  'startedAt': Task._dateTimeToJson(instance.startedAt),
  'plannedForDate': Task._dateTimeToJson(instance.plannedForDate),
  'extendedMinutes': instance.extendedMinutes,
};
