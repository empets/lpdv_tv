// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'live_stream_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LiveStreamModel _$LiveStreamModelFromJson(Map<String, dynamic> json) =>
    _LiveStreamModel(
      id: json['id'] as String,
      slug: json['slug'] as String,
      title: json['title'] as String,
      streamUrl: json['streamUrl'] as String,
      isAudioOnly: json['isAudioOnly'] as bool,
      startAt: json['startAt'] as String,
      endAt: json['endAt'] as String?,
      isActive: json['isActive'] as bool,
      status: json['status'] as String?,
      thumbnailUrl: json['thumbnailUrl'] as String?,
      description: json['description'] as String?,
      tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
    );

Map<String, dynamic> _$LiveStreamModelToJson(_LiveStreamModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'slug': instance.slug,
      'title': instance.title,
      'streamUrl': instance.streamUrl,
      'isAudioOnly': instance.isAudioOnly,
      'startAt': instance.startAt,
      'endAt': instance.endAt,
      'isActive': instance.isActive,
      'status': instance.status,
      'thumbnailUrl': instance.thumbnailUrl,
      'description': instance.description,
      'tags': instance.tags,
    };
