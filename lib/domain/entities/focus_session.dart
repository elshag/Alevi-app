import 'package:cloud_firestore/cloud_firestore.dart';

class FocusSession {
  final String id;
  final String intention;
  final String? reflection;
  final int durationSeconds;
  final DateTime? completedAt;
  final DateTime? createdAt;

  FocusSession({
    required this.id,
    required this.intention,
    this.reflection,
    required this.durationSeconds,
    this.completedAt,
    this.createdAt,
  });

  FocusSession copyWith({
    String? id,
    String? intention,
    String? reflection,
    int? durationSeconds,
    DateTime? completedAt,
    DateTime? createdAt,
  }) {
    return FocusSession(
      id: id ?? this.id,
      intention: intention ?? this.intention,
      reflection: reflection ?? this.reflection,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      completedAt: completedAt ?? this.completedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'intention': intention,
      'reflection': reflection,
      'durationSeconds': durationSeconds,
      'completedAt': completedAt,
      'createdAt': createdAt,
    };
  }

  factory FocusSession.fromMap(String id, Map<String, dynamic> map) {
    return FocusSession(
      id: id,
      intention: map['intention'] ?? '',
      reflection: map['reflection'],
      durationSeconds: map['durationSeconds'] ?? 0,
      completedAt: (map['completedAt'] as Timestamp?)?.toDate(),
      createdAt: (map['createdAt'] as Timestamp?)?.toDate(),
    );
  }
}

