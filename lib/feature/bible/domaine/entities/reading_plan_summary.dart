import 'package:freezed_annotation/freezed_annotation.dart';

part 'reading_plan_summary.freezed.dart';
part 'reading_plan_summary.g.dart';

/// Résumé d'un plan de lecture (schéma OpenAPI `ReadingPlanSummary`).
@freezed
abstract class ReadingPlanSummary with _$ReadingPlanSummary {
  factory ReadingPlanSummary({
    required String id,
    required String slug,
    required String title,
    String? description,
    @Default(0) int durationDays,
    ReadingPlanSummaryProgress? progress,
  }) = _ReadingPlanSummary;

  factory ReadingPlanSummary.fromJson(Map<String, dynamic> json) =>
      _$ReadingPlanSummaryFromJson(json);
}

@freezed
abstract class ReadingPlanSummaryProgress with _$ReadingPlanSummaryProgress {
  factory ReadingPlanSummaryProgress({
    @Default(0) int currentDay,
    @Default(0) int completedCount,
  }) = _ReadingPlanSummaryProgress;

  factory ReadingPlanSummaryProgress.fromJson(Map<String, dynamic> json) =>
      _$ReadingPlanSummaryProgressFromJson(json);
}
