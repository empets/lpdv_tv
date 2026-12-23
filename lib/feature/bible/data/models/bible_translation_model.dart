import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:lpdv_tv/core/extention/app_extention.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_translation.dart';

part 'bible_translation_model.freezed.dart';
part 'bible_translation_model.g.dart';

/// Modèle de données d'une traduction biblique (OpenAPI `BibleTranslation`).
@freezed
abstract class BibleTranslationModel with _$BibleTranslationModel {
  factory BibleTranslationModel({
    String? id,
    String? code,
    String? name,
    String? language,
    bool? isDefault,
  }) = _BibleTranslationModel;

  factory BibleTranslationModel.fromJson(Map<String, dynamic> json) =>
      _$BibleTranslationModelFromJson(json);

  static BibleTranslation toDomain(BibleTranslationModel model) {
    return BibleTranslation(
      id: model.id.getOrEmpty(),
      code: model.code.getOrEmpty(),
      name: model.name.getOrEmpty(),
      language: model.language.getOrEmpty(),
      isDefault: model.isDefault ?? false,
    );
  }
}
