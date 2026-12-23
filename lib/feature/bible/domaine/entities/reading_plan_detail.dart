import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:lpdv_tv/feature/bible/domaine/entities/reading_plan_day.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/reading_plan_progress.dart';

part 'reading_plan_detail.freezed.dart';
part 'reading_plan_detail.g.dart';

/// Détail d'un plan de lecture (schéma OpenAPI `ReadingPlanDetail`).
@freezed
abstract class ReadingPlanDetail with _$ReadingPlanDetail {
  factory ReadingPlanDetail({
    required String id,
    required String slug,
    required String title,
    String? description,
    @Default(0) int durationDays,
    @Default(<ReadingPlanDay>[]) List<ReadingPlanDay> days,
    ReadingPlanProgress? userProgress,
  }) = _ReadingPlanDetail;

  factory ReadingPlanDetail.fromJson(Map<String, dynamic> json) =>
      _$ReadingPlanDetailFromJson(json);
}
