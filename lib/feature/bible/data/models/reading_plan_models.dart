import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:lpdv_tv/core/extention/app_extention.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/reading_plan_day.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/reading_plan_detail.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/reading_plan_progress.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/reading_plan_ref.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/reading_plan_summary.dart';

part 'reading_plan_models.freezed.dart';
part 'reading_plan_models.g.dart';

@freezed
abstract class ReadingPlanSummaryProgressModel
    with _$ReadingPlanSummaryProgressModel {
  factory ReadingPlanSummaryProgressModel({
    int? currentDay,
    int? completedCount,
  }) = _ReadingPlanSummaryProgressModel;

  factory ReadingPlanSummaryProgressModel.fromJson(Map<String, dynamic> json) =>
      _$ReadingPlanSummaryProgressModelFromJson(json);

  static ReadingPlanSummaryProgress toDomain(
    ReadingPlanSummaryProgressModel model,
  ) {
    return ReadingPlanSummaryProgress(
      currentDay: model.currentDay ?? 0,
      completedCount: model.completedCount ?? 0,
    );
  }
}

/// Modèle de données d'un résumé de plan (OpenAPI `ReadingPlanSummary`).
@freezed
abstract class ReadingPlanSummaryModel with _$ReadingPlanSummaryModel {
  factory ReadingPlanSummaryModel({
    String? id,
    String? slug,
    String? title,
    String? description,
    int? durationDays,
    ReadingPlanSummaryProgressModel? progress,
  }) = _ReadingPlanSummaryModel;

  factory ReadingPlanSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$ReadingPlanSummaryModelFromJson(json);

  static ReadingPlanSummary toDomain(ReadingPlanSummaryModel model) {
    return ReadingPlanSummary(
      id: model.id.getOrEmpty(),
      slug: model.slug.getOrEmpty(),
      title: model.title.getOrEmpty(),
      description: model.description,
      durationDays: model.durationDays ?? 0,
      progress: model.progress == null
          ? null
          : ReadingPlanSummaryProgressModel.toDomain(model.progress!),
    );
  }
}

/// Modèle de données d'une référence de lecture (OpenAPI `ReadingPlanRef`).
@freezed
abstract class ReadingPlanRefModel with _$ReadingPlanRefModel {
  factory ReadingPlanRefModel({String? book, String? chapters}) =
      _ReadingPlanRefModel;

  factory ReadingPlanRefModel.fromJson(Map<String, dynamic> json) =>
      _$ReadingPlanRefModelFromJson(json);

  static ReadingPlanRef toDomain(ReadingPlanRefModel model) {
    return ReadingPlanRef(
      book: model.book.getOrEmpty(),
      chapters: model.chapters.getOrEmpty(),
    );
  }
}

/// Modèle de données d'un jour de plan (OpenAPI `ReadingPlanDay`).
@freezed
abstract class ReadingPlanDayModel with _$ReadingPlanDayModel {
  factory ReadingPlanDayModel({
    int? dayNumber,
    String? title,
    List<ReadingPlanRefModel>? references,
    String? notes,
  }) = _ReadingPlanDayModel;

  factory ReadingPlanDayModel.fromJson(Map<String, dynamic> json) =>
      _$ReadingPlanDayModelFromJson(json);

  static ReadingPlanDay toDomain(ReadingPlanDayModel model) {
    return ReadingPlanDay(
      dayNumber: model.dayNumber ?? 0,
      title: model.title,
      references: (model.references ?? const <ReadingPlanRefModel>[])
          .map(ReadingPlanRefModel.toDomain)
          .toList(),
      notes: model.notes,
    );
  }
}

/// Modèle de données de la progression (OpenAPI `ReadingPlanProgress`).
@freezed
abstract class ReadingPlanProgressModel with _$ReadingPlanProgressModel {
  factory ReadingPlanProgressModel({
    int? currentDay,
    List<int>? completedDays,
  }) = _ReadingPlanProgressModel;

  factory ReadingPlanProgressModel.fromJson(Map<String, dynamic> json) =>
      _$ReadingPlanProgressModelFromJson(json);

  static ReadingPlanProgress toDomain(ReadingPlanProgressModel model) {
    return ReadingPlanProgress(
      currentDay: model.currentDay ?? 0,
      completedDays: model.completedDays ?? const <int>[],
    );
  }
}

/// Modèle de données d'un plan détaillé (OpenAPI `ReadingPlanDetail`).
@freezed
abstract class ReadingPlanDetailModel with _$ReadingPlanDetailModel {
  factory ReadingPlanDetailModel({
    String? id,
    String? slug,
    String? title,
    String? description,
    int? durationDays,
    List<ReadingPlanDayModel>? days,
    ReadingPlanProgressModel? userProgress,
  }) = _ReadingPlanDetailModel;

  factory ReadingPlanDetailModel.fromJson(Map<String, dynamic> json) =>
      _$ReadingPlanDetailModelFromJson(json);

  static ReadingPlanDetail toDomain(ReadingPlanDetailModel model) {
    return ReadingPlanDetail(
      id: model.id.getOrEmpty(),
      slug: model.slug.getOrEmpty(),
      title: model.title.getOrEmpty(),
      description: model.description,
      durationDays: model.durationDays ?? 0,
      days: (model.days ?? const <ReadingPlanDayModel>[])
          .map(ReadingPlanDayModel.toDomain)
          .toList(),
      userProgress: model.userProgress == null
          ? null
          : ReadingPlanProgressModel.toDomain(model.userProgress!),
    );
  }
}
