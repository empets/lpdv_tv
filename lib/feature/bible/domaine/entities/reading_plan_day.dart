import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:lpdv_tv/feature/bible/domaine/entities/reading_plan_ref.dart';

part 'reading_plan_day.freezed.dart';
part 'reading_plan_day.g.dart';

/// Jour d'un plan de lecture (schéma OpenAPI `ReadingPlanDay`).
@freezed
abstract class ReadingPlanDay with _$ReadingPlanDay {
  factory ReadingPlanDay({
    required int dayNumber,
    String? title,
    @Default(<ReadingPlanRef>[]) List<ReadingPlanRef> references,
    String? notes,
  }) = _ReadingPlanDay;

  factory ReadingPlanDay.fromJson(Map<String, dynamic> json) =>
      _$ReadingPlanDayFromJson(json);
}
