// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_respons.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AuthRegisterRespons _$AuthRegisterResponsFromJson(Map<String, dynamic> json) =>
    _AuthRegisterRespons(
      accessToken: json['accessToken'] as String,
      refreshToken: json['refreshToken'] as String,
      user: AuthRegisterUserRespons.fromJson(
        json['user'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$AuthRegisterResponsToJson(
  _AuthRegisterRespons instance,
) => <String, dynamic>{
  'accessToken': instance.accessToken,
  'refreshToken': instance.refreshToken,
  'user': instance.user,
};

_AuthRegisterUserRespons _$AuthRegisterUserResponsFromJson(
  Map<String, dynamic> json,
) => _AuthRegisterUserRespons(
  id: json['id'] as String,
  name: json['name'] as String,
  email: json['email'] as String,
  username: json['username'] as String,
  avatarUrl: json['avatarUrl'] as String,
  roles: (json['roles'] as List<dynamic>).map((e) => e as String).toList(),
);

Map<String, dynamic> _$AuthRegisterUserResponsToJson(
  _AuthRegisterUserRespons instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'email': instance.email,
  'username': instance.username,
  'avatarUrl': instance.avatarUrl,
  'roles': instance.roles,
};

_AuthLoginRespons _$AuthLoginResponsFromJson(Map<String, dynamic> json) =>
    _AuthLoginRespons(
      accessToken: json['accessToken'] as String,
      refreshToken: json['refreshToken'] as String,
    );

Map<String, dynamic> _$AuthLoginResponsToJson(_AuthLoginRespons instance) =>
    <String, dynamic>{
      'accessToken': instance.accessToken,
      'refreshToken': instance.refreshToken,
    };
