// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RequestAuthRegister _$RequestAuthRegisterFromJson(Map<String, dynamic> json) =>
    _RequestAuthRegister(
      name: json['name'] as String,
      email: json['email'] as String,
      password: json['password'] as String,
      phone: json['phone'] as String? ?? "",
      birthDate: json['birthDate'] as String? ?? "",
      city: json['city'] as String? ?? "",
      country: json['country'] as String? ?? "",
      churchId:
          json['churchId'] as String? ?? "00000000-0000-0000-0000-000000000000",
      conversionDate: json['conversionDate'] as String? ?? "",
    );

Map<String, dynamic> _$RequestAuthRegisterToJson(
  _RequestAuthRegister instance,
) => <String, dynamic>{
  'name': instance.name,
  'email': instance.email,
  'password': instance.password,
  'phone': instance.phone,
  'birthDate': instance.birthDate,
  'city': instance.city,
  'country': instance.country,
  'churchId': instance.churchId,
  'conversionDate': instance.conversionDate,
};

_RequestAuthLogin _$RequestAuthLoginFromJson(Map<String, dynamic> json) =>
    _RequestAuthLogin(
      email: json['email'] as String,
      password: json['password'] as String,
    );

Map<String, dynamic> _$RequestAuthLoginToJson(_RequestAuthLogin instance) =>
    <String, dynamic>{'email': instance.email, 'password': instance.password};
