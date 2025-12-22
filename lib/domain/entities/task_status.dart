import 'package:json_annotation/json_annotation.dart';

enum TaskStatus {
  @JsonValue('todo')
  todo,
  
  @JsonValue('planned')
  planned,
  
  @JsonValue('in_progress')
  inProgress,
  
  @JsonValue('completed')
  completed,
  
  @JsonValue('partial')
  partial,
}

enum PlannedBlock {
  @JsonValue('morning')
  morning,
  
  @JsonValue('afternoon')
  afternoon,
  
  @JsonValue('evening')
  evening,
}

