// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bible_translation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BibleTranslation _$BibleTranslationFromJson(Map<String, dynamic> json) =>
    _BibleTranslation(
      id: json['id'] as String,
      code: json['code'] as String,
      name: json['name'] as String,
      language: json['language'] as String,
      isDefault: json['isDefault'] as bool? ?? false,
    );

Map<String, dynamic> _$BibleTranslationToJson(_BibleTranslation instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'name': instance.name,
      'language': instance.language,
      'isDefault': instance.isDefault,
    };
