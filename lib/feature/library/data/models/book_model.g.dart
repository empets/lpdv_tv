// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'book_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BookModel _$BookModelFromJson(Map<String, dynamic> json) => _BookModel(
  id: json['id'] as String?,
  slug: json['slug'] as String?,
  title: json['title'] as String?,
  translations: json['translations'] == null
      ? null
      : BookTranslationsModel.fromJson(
          json['translations'] as Map<String, dynamic>,
        ),
  format: json['format'] as String?,
  description: json['description'] as String?,
  coverUrl: json['coverUrl'] as String?,
  author: json['author'] == null
      ? null
      : BookAuthorModel.fromJson(json['author'] as Map<String, dynamic>),
  priceCents: (json['priceCents'] as num?)?.toDouble(),
  currency: json['currency'] as String?,
  isFree: json['isFree'] as bool?,
  hasFile: json['hasFile'] as bool?,
  hasSample: json['hasSample'] as bool?,
  downloadsCount: (json['downloadsCount'] as num?)?.toInt(),
  category: json['category'] as String?,
);

Map<String, dynamic> _$BookModelToJson(_BookModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'slug': instance.slug,
      'title': instance.title,
      'translations': instance.translations,
      'format': instance.format,
      'description': instance.description,
      'coverUrl': instance.coverUrl,
      'author': instance.author,
      'priceCents': instance.priceCents,
      'currency': instance.currency,
      'isFree': instance.isFree,
      'hasFile': instance.hasFile,
      'hasSample': instance.hasSample,
      'downloadsCount': instance.downloadsCount,
      'category': instance.category,
    };

_BookTranslationsModel _$BookTranslationsModelFromJson(
  Map<String, dynamic> json,
) => _BookTranslationsModel(
  title: json['title'] as String?,
  description: json['description'] as String?,
  category: json['category'] as String?,
);

Map<String, dynamic> _$BookTranslationsModelToJson(
  _BookTranslationsModel instance,
) => <String, dynamic>{
  'title': instance.title,
  'description': instance.description,
  'category': instance.category,
};

_BookAuthorModel _$BookAuthorModelFromJson(Map<String, dynamic> json) =>
    _BookAuthorModel(
      id: json['id'] as String?,
      name: json['name'] as String?,
      slug: json['slug'] as String?,
      intervenant: json['intervenant'] == null
          ? null
          : BookAuthorIntervenantModel.fromJson(
              json['intervenant'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$BookAuthorModelToJson(_BookAuthorModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'slug': instance.slug,
      'intervenant': instance.intervenant,
    };

_BookAuthorIntervenantModel _$BookAuthorIntervenantModelFromJson(
  Map<String, dynamic> json,
) => _BookAuthorIntervenantModel(
  slug: json['slug'] as String?,
  name: json['name'] as String?,
);

Map<String, dynamic> _$BookAuthorIntervenantModelToJson(
  _BookAuthorIntervenantModel instance,
) => <String, dynamic>{'slug': instance.slug, 'name': instance.name};
