// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bible_translation_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BibleTranslationModel _$BibleTranslationModelFromJson(
  Map<String, dynamic> json,
) => _BibleTranslationModel(
  id: json['id'] as String?,
  code: json['code'] as String?,
  name: json['name'] as String?,
  language: json['language'] as String?,
  isDefault: json['isDefault'] as bool?,
);

Map<String, dynamic> _$BibleTranslationModelToJson(
  _BibleTranslationModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'code': instance.code,
  'name': instance.name,
  'language': instance.language,
  'isDefault': instance.isDefault,
};
