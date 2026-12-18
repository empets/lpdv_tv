import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:lpdv_tv/core/extention/app_extention.dart';
import 'package:lpdv_tv/feature/feature_update/domaine/entities/feature_update.dart';

part 'feature_update_model.freezed.dart';
part 'feature_update_model.g.dart';

/// Modèle JSON d'une annonce de nouvelle fonctionnalité.
@freezed
abstract class FeatureUpdateModel with _$FeatureUpdateModel {
  factory FeatureUpdateModel({
    required String id,
    String? title,
    String? description,
    bool? isRequired,
  }) = _FeatureUpdateModel;

  factory FeatureUpdateModel.fromJson(Map<String, dynamic> json) =>
      _$FeatureUpdateModelFromJson(json);

  static FeatureUpdate toDomain(FeatureUpdateModel model) {
    return FeatureUpdate(
      id: model.id,
      title: model.title.getOrEmpty(),
      description: model.description.getOrEmpty(),
      isRequired: model.isRequired ?? false,
    );
  }
}
