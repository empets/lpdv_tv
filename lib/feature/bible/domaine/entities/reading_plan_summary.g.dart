// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reading_plan_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReadingPlanSummary _$ReadingPlanSummaryFromJson(Map<String, dynamic> json) =>
    _ReadingPlanSummary(
      id: json['id'] as String,
      slug: json['slug'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      durationDays: (json['durationDays'] as num?)?.toInt() ?? 0,
      progress: json['progress'] == null
          ? null
          : ReadingPlanSummaryProgress.fromJson(
              json['progress'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$ReadingPlanSummaryToJson(_ReadingPlanSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'slug': instance.slug,
      'title': instance.title,
      'description': instance.description,
      'durationDays': instance.durationDays,
      'progress': instance.progress,
    };

_ReadingPlanSummaryProgress _$ReadingPlanSummaryProgressFromJson(
  Map<String, dynamic> json,
) => _ReadingPlanSummaryProgress(
  currentDay: (json['currentDay'] as num?)?.toInt() ?? 0,
  completedCount: (json['completedCount'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$ReadingPlanSummaryProgressToJson(
  _ReadingPlanSummaryProgress instance,
) => <String, dynamic>{
  'currentDay': instance.currentDay,
  'completedCount': instance.completedCount,
};
