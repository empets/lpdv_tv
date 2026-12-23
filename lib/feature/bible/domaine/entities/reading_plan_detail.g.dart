// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reading_plan_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReadingPlanDetail _$ReadingPlanDetailFromJson(Map<String, dynamic> json) =>
    _ReadingPlanDetail(
      id: json['id'] as String,
      slug: json['slug'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      durationDays: (json['durationDays'] as num?)?.toInt() ?? 0,
      days:
          (json['days'] as List<dynamic>?)
              ?.map((e) => ReadingPlanDay.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ReadingPlanDay>[],
      userProgress: json['userProgress'] == null
          ? null
          : ReadingPlanProgress.fromJson(
              json['userProgress'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$ReadingPlanDetailToJson(_ReadingPlanDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'slug': instance.slug,
      'title': instance.title,
      'description': instance.description,
      'durationDays': instance.durationDays,
      'days': instance.days,
      'userProgress': instance.userProgress,
    };
