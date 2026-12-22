import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:lpdv_tv/feature/favorites/domaine/entities/content_collections.dart';

part 'content_collections_model.freezed.dart';
part 'content_collections_model.g.dart';

@freezed
abstract class ContentCollectionsModel with _$ContentCollectionsModel {
  factory ContentCollectionsModel({
    bool? favorite,
    bool? watchLater,
    List<String>? playlistIds,
  }) = _ContentCollectionsModel;

  factory ContentCollectionsModel.fromJson(Map<String, dynamic> json) =>
      _$ContentCollectionsModelFromJson(json);

  static ContentCollections toDomain(ContentCollectionsModel model) {
    return ContentCollections(
      favorite: model.favorite ?? false,
      watchLater: model.watchLater ?? false,
      playlistIds: model.playlistIds ?? const [],
    );
  }
}

@freezed
abstract class FavoriteToggleModel with _$FavoriteToggleModel {
  factory FavoriteToggleModel({bool? on}) = _FavoriteToggleModel;

  factory FavoriteToggleModel.fromJson(Map<String, dynamic> json) =>
      _$FavoriteToggleModelFromJson(json);

  static FavoriteToggle toDomain(FavoriteToggleModel model) {
    return FavoriteToggle(on: model.on ?? false);
  }
}
