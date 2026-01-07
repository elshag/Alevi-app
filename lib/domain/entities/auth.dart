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

  User({required this.id, this.email, this.name, this.notificationsEnabled});

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);
}
