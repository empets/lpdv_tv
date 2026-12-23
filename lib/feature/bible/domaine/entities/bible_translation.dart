import 'package:freezed_annotation/freezed_annotation.dart';

part 'bible_translation.freezed.dart';
part 'bible_translation.g.dart';

/// Traduction biblique disponible (schéma OpenAPI `BibleTranslation`).
@freezed
abstract class BibleTranslation with _$BibleTranslation {
  factory BibleTranslation({
    required String id,
    required String code,
    required String name,
    required String language,
    @Default(false) bool isDefault,
  }) = _BibleTranslation;

  factory BibleTranslation.fromJson(Map<String, dynamic> json) =>
      _$BibleTranslationFromJson(json);
}
