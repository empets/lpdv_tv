// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feature_update_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FeatureUpdateModel _$FeatureUpdateModelFromJson(Map<String, dynamic> json) =>
    _FeatureUpdateModel(
      id: json['id'] as String,
      title: json['title'] as String?,
      description: json['description'] as String?,
      isRequired: json['isRequired'] as bool?,
    );

Map<String, dynamic> _$FeatureUpdateModelToJson(_FeatureUpdateModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'isRequired': instance.isRequired,
    };
