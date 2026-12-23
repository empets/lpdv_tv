import 'package:freezed_annotation/freezed_annotation.dart';

part 'reading_plan_ref.freezed.dart';
part 'reading_plan_ref.g.dart';

/// Référence de lecture d'un jour de plan (schéma OpenAPI `ReadingPlanRef`).
@freezed
abstract class ReadingPlanRef with _$ReadingPlanRef {
  factory ReadingPlanRef({
    required String book,
    required String chapters,
  }) = _ReadingPlanRef;

  factory ReadingPlanRef.fromJson(Map<String, dynamic> json) =>
      _$ReadingPlanRefFromJson(json);
}
