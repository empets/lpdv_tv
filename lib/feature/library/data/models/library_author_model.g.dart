// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'library_author_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LibraryAuthorEntryModel _$LibraryAuthorEntryModelFromJson(
  Map<String, dynamic> json,
) => _LibraryAuthorEntryModel(
  id: json['id'] as String?,
  name: json['name'] as String?,
  slug: json['slug'] as String?,
  bio: json['bio'] as String?,
  photoUrl: json['photoUrl'] as String?,
  booksCount: (json['booksCount'] as num?)?.toInt(),
);

Map<String, dynamic> _$LibraryAuthorEntryModelToJson(
  _LibraryAuthorEntryModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'slug': instance.slug,
  'bio': instance.bio,
  'photoUrl': instance.photoUrl,
  'booksCount': instance.booksCount,
};
