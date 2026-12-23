// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reading_plan_day.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReadingPlanDay _$ReadingPlanDayFromJson(Map<String, dynamic> json) =>
    _ReadingPlanDay(
      dayNumber: (json['dayNumber'] as num).toInt(),
      title: json['title'] as String?,
      references:
          (json['references'] as List<dynamic>?)
              ?.map((e) => ReadingPlanRef.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ReadingPlanRef>[],
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$ReadingPlanDayToJson(_ReadingPlanDay instance) =>
    <String, dynamic>{
      'dayNumber': instance.dayNumber,
      'title': instance.title,
      'references': instance.references,
      'notes': instance.notes,
    };
