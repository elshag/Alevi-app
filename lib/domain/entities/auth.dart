import 'package:json_annotation/json_annotation.dart';

part 'auth.g.dart';

@JsonSerializable()
class Auth {
  final String jwt;
  final User user;

  Auth({required this.jwt, required this.user});

  factory Auth.fromJson(Map<String, dynamic> json) => _$AuthFromJson(json);
  Map<String, dynamic> toJson() => _$AuthToJson(this);
}

@JsonSerializable()
class User {
  final String id;
  final String? email;
  final String? name;
  final bool? notificationsEnabled;
  final int? dayStartTime;
  final int? dayEndTime;
  final int? dailyEstimate;

  User({
    required this.id,
    this.email,
    this.name,
    this.notificationsEnabled,
    this.dayStartTime,
    this.dayEndTime,
    this.dailyEstimate,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);

  User copyWith({
    String? id,
    String? email,
    String? name,
    bool? notificationsEnabled,
    int? dayStartTime,
    int? dayEndTime,
    int? dailyEstimate,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      dayStartTime: dayStartTime ?? this.dayStartTime,
      dayEndTime: dayEndTime ?? this.dayEndTime,
      dailyEstimate: dailyEstimate ?? this.dailyEstimate,
    );
  }
}
