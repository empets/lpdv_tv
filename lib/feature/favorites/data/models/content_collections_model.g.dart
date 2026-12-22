// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'content_collections_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ContentCollectionsModel _$ContentCollectionsModelFromJson(
  Map<String, dynamic> json,
) => _ContentCollectionsModel(
  favorite: json['favorite'] as bool?,
  watchLater: json['watchLater'] as bool?,
  playlistIds: (json['playlistIds'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$ContentCollectionsModelToJson(
  _ContentCollectionsModel instance,
) => <String, dynamic>{
  'favorite': instance.favorite,
  'watchLater': instance.watchLater,
  'playlistIds': instance.playlistIds,
};

_FavoriteToggleModel _$FavoriteToggleModelFromJson(Map<String, dynamic> json) =>
    _FavoriteToggleModel(on: json['on'] as bool?);

Map<String, dynamic> _$FavoriteToggleModelToJson(
  _FavoriteToggleModel instance,
) => <String, dynamic>{'on': instance.on};
