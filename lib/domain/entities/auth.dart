import 'package:json_annotation/json_annotation.dart';
import 'user_type.dart';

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
  @JsonKey(fromJson: _userTypeFromJson, toJson: _userTypeToJson)
  final UserType userType;

  User({
    required this.id,
    this.email,
    this.name,
    this.notificationsEnabled,
    this.dayStartTime,
    this.dayEndTime,
    this.dailyEstimate,
    this.userType = UserType.regular,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);

  static UserType _userTypeFromJson(dynamic json) {
    if (json is String) {
      return UserType.fromString(json);
    }
    return UserType.regular;
  }

  static String _userTypeToJson(UserType userType) => userType.name;

  User copyWith({
    String? id,
    String? email,
    String? name,
    bool? notificationsEnabled,
    int? dayStartTime,
    int? dayEndTime,
    int? dailyEstimate,
    UserType? userType,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      dayStartTime: dayStartTime ?? this.dayStartTime,
      dayEndTime: dayEndTime ?? this.dayEndTime,
      dailyEstimate: dailyEstimate ?? this.dailyEstimate,
      userType: userType ?? this.userType,
    );
  }
}
