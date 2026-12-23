import 'package:freezed_annotation/freezed_annotation.dart';

part 'reading_plan_progress.freezed.dart';
part 'reading_plan_progress.g.dart';

/// Progression d'un utilisateur sur un plan (OpenAPI `ReadingPlanProgress`).
@freezed
abstract class ReadingPlanProgress with _$ReadingPlanProgress {
  factory ReadingPlanProgress({
    @Default(0) int currentDay,
    @Default(<int>[]) List<int> completedDays,
  }) = _ReadingPlanProgress;

  factory ReadingPlanProgress.fromJson(Map<String, dynamic> json) =>
      _$ReadingPlanProgressFromJson(json);
}
