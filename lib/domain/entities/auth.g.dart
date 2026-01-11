// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Auth _$AuthFromJson(Map<String, dynamic> json) => Auth(
  jwt: json['jwt'] as String,
  user: User.fromJson(json['user'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AuthToJson(Auth instance) => <String, dynamic>{
  'jwt': instance.jwt,
  'user': instance.user,
};

User _$UserFromJson(Map<String, dynamic> json) => User(
  id: json['id'] as String,
  email: json['email'] as String?,
  name: json['name'] as String?,
  notificationsEnabled: json['notificationsEnabled'] as bool?,
  dayStartTime: (json['dayStartTime'] as num?)?.toInt(),
  dayEndTime: (json['dayEndTime'] as num?)?.toInt(),
  dailyEstimate: (json['dailyEstimate'] as num?)?.toInt(),
  userType: json['userType'] == null
      ? UserType.regular
      : User._userTypeFromJson(json['userType']),
);

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
  'id': instance.id,
  'email': instance.email,
  'name': instance.name,
  'notificationsEnabled': instance.notificationsEnabled,
  'dayStartTime': instance.dayStartTime,
  'dayEndTime': instance.dayEndTime,
  'dailyEstimate': instance.dailyEstimate,
  'userType': User._userTypeToJson(instance.userType),
};
