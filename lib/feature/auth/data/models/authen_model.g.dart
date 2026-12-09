// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'authen_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AuthRegisterResponsModel _$AuthRegisterResponsModelFromJson(
  Map<String, dynamic> json,
) => _AuthRegisterResponsModel(
  accessToken: json['accessToken'] as String?,
  refreshToken: json['refreshToken'] as String?,
  user: AuthRegisterUserResponsModel.fromJson(
    json['user'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$AuthRegisterResponsModelToJson(
  _AuthRegisterResponsModel instance,
) => <String, dynamic>{
  'accessToken': instance.accessToken,
  'refreshToken': instance.refreshToken,
  'user': instance.user,
};

_AuthRegisterUserResponsModel _$AuthRegisterUserResponsModelFromJson(
  Map<String, dynamic> json,
) => _AuthRegisterUserResponsModel(
  id: json['id'] as String?,
  name: json['name'] as String?,
  email: json['email'] as String?,
  username: json['username'] as String?,
  avatarUrl: json['avatarUrl'] as String?,
  roles: (json['roles'] as List<dynamic>?)?.map((e) => e as String).toList(),
);

Map<String, dynamic> _$AuthRegisterUserResponsModelToJson(
  _AuthRegisterUserResponsModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'email': instance.email,
  'username': instance.username,
  'avatarUrl': instance.avatarUrl,
  'roles': instance.roles,
};

_AuthLoginResponsModel _$AuthLoginResponsModelFromJson(
  Map<String, dynamic> json,
) => _AuthLoginResponsModel(
  accessToken: json['accessToken'] as String?,
  refreshToken: json['refreshToken'] as String?,
);

Map<String, dynamic> _$AuthLoginResponsModelToJson(
  _AuthLoginResponsModel instance,
) => <String, dynamic>{
  'accessToken': instance.accessToken,
  'refreshToken': instance.refreshToken,
};
