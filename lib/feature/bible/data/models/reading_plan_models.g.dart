// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reading_plan_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReadingPlanSummaryProgressModel _$ReadingPlanSummaryProgressModelFromJson(
  Map<String, dynamic> json,
) => _ReadingPlanSummaryProgressModel(
  currentDay: (json['currentDay'] as num?)?.toInt(),
  completedCount: (json['completedCount'] as num?)?.toInt(),
);

Map<String, dynamic> _$ReadingPlanSummaryProgressModelToJson(
  _ReadingPlanSummaryProgressModel instance,
) => <String, dynamic>{
  'currentDay': instance.currentDay,
  'completedCount': instance.completedCount,
};

_ReadingPlanSummaryModel _$ReadingPlanSummaryModelFromJson(
  Map<String, dynamic> json,
) => _ReadingPlanSummaryModel(
  id: json['id'] as String?,
  slug: json['slug'] as String?,
  title: json['title'] as String?,
  description: json['description'] as String?,
  durationDays: (json['durationDays'] as num?)?.toInt(),
  progress: json['progress'] == null
      ? null
      : ReadingPlanSummaryProgressModel.fromJson(
          json['progress'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$ReadingPlanSummaryModelToJson(
  _ReadingPlanSummaryModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'slug': instance.slug,
  'title': instance.title,
  'description': instance.description,
  'durationDays': instance.durationDays,
  'progress': instance.progress,
};

_ReadingPlanRefModel _$ReadingPlanRefModelFromJson(Map<String, dynamic> json) =>
    _ReadingPlanRefModel(
      book: json['book'] as String?,
      chapters: json['chapters'] as String?,
    );

Map<String, dynamic> _$ReadingPlanRefModelToJson(
  _ReadingPlanRefModel instance,
) => <String, dynamic>{'book': instance.book, 'chapters': instance.chapters};

_ReadingPlanDayModel _$ReadingPlanDayModelFromJson(Map<String, dynamic> json) =>
    _ReadingPlanDayModel(
      dayNumber: (json['dayNumber'] as num?)?.toInt(),
      title: json['title'] as String?,
      references: (json['references'] as List<dynamic>?)
          ?.map((e) => ReadingPlanRefModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$ReadingPlanDayModelToJson(
  _ReadingPlanDayModel instance,
) => <String, dynamic>{
  'dayNumber': instance.dayNumber,
  'title': instance.title,
  'references': instance.references,
  'notes': instance.notes,
};

_ReadingPlanProgressModel _$ReadingPlanProgressModelFromJson(
  Map<String, dynamic> json,
) => _ReadingPlanProgressModel(
  currentDay: (json['currentDay'] as num?)?.toInt(),
  completedDays: (json['completedDays'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
);

Map<String, dynamic> _$ReadingPlanProgressModelToJson(
  _ReadingPlanProgressModel instance,
) => <String, dynamic>{
  'currentDay': instance.currentDay,
  'completedDays': instance.completedDays,
};

_ReadingPlanDetailModel _$ReadingPlanDetailModelFromJson(
  Map<String, dynamic> json,
) => _ReadingPlanDetailModel(
  id: json['id'] as String?,
  slug: json['slug'] as String?,
  title: json['title'] as String?,
  description: json['description'] as String?,
  durationDays: (json['durationDays'] as num?)?.toInt(),
  days: (json['days'] as List<dynamic>?)
      ?.map((e) => ReadingPlanDayModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  userProgress: json['userProgress'] == null
      ? null
      : ReadingPlanProgressModel.fromJson(
          json['userProgress'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$ReadingPlanDetailModelToJson(
  _ReadingPlanDetailModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'slug': instance.slug,
  'title': instance.title,
  'description': instance.description,
  'durationDays': instance.durationDays,
  'days': instance.days,
  'userProgress': instance.userProgress,
};
