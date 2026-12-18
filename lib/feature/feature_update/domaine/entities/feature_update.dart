import 'package:freezed_annotation/freezed_annotation.dart';

part 'feature_update.freezed.dart';

/// Annonce d'une nouvelle fonctionnalité disponible, retournée par l'API.
@freezed
abstract class FeatureUpdate with _$FeatureUpdate {
  const factory FeatureUpdate({
    required String id,
    required String title,
    required String description,
    required bool isRequired,
  }) = _FeatureUpdate;
}
