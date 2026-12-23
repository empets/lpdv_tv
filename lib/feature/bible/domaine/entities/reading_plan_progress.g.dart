// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reading_plan_progress.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReadingPlanProgress _$ReadingPlanProgressFromJson(Map<String, dynamic> json) =>
    _ReadingPlanProgress(
      currentDay: (json['currentDay'] as num?)?.toInt() ?? 0,
      completedDays:
          (json['completedDays'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const <int>[],
    );

Map<String, dynamic> _$ReadingPlanProgressToJson(
  _ReadingPlanProgress instance,
) => <String, dynamic>{
  'currentDay': instance.currentDay,
  'completedDays': instance.completedDays,
};
