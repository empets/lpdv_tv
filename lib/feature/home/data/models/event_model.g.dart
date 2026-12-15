// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EventModel _$EventModelFromJson(Map<String, dynamic> json) => _EventModel(
  id: json['id'] as String?,
  slug: json['slug'] as String?,
  title: json['title'] as String?,
  description: json['description'] as String?,
  imageUrl: json['imageUrl'] as String?,
  startAt: json['startAt'] as String?,
  endAt: json['endAt'] as String?,
  location: json['location'] as String?,
);

Map<String, dynamic> _$EventModelToJson(_EventModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'slug': instance.slug,
      'title': instance.title,
      'description': instance.description,
      'imageUrl': instance.imageUrl,
      'startAt': instance.startAt,
      'endAt': instance.endAt,
      'location': instance.location,
    };
