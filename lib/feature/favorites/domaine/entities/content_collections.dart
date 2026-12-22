import 'package:freezed_annotation/freezed_annotation.dart';

part 'content_collections.freezed.dart';

/// État d'un contenu pour l'utilisateur connecté (`ContentCollections`).
@freezed
abstract class ContentCollections with _$ContentCollections {
  factory ContentCollections({
    required bool favorite,
    required bool watchLater,
    required List<String> playlistIds,
  }) = _ContentCollections;
}

/// Résultat d'une bascule favori (`{ "on": boolean }`).
@freezed
abstract class FavoriteToggle with _$FavoriteToggle {
  factory FavoriteToggle({required bool on}) = _FavoriteToggle;
}
