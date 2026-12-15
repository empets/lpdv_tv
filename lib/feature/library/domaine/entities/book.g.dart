// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'book.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BookAuthor _$BookAuthorFromJson(Map<String, dynamic> json) => _BookAuthor(
  id: json['id'] as String,
  name: json['name'] as String,
  slug: json['slug'] as String,
  intervenant: json['intervenant'] == null
      ? null
      : BookAuthorIntervenant.fromJson(
          json['intervenant'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$BookAuthorToJson(_BookAuthor instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'slug': instance.slug,
      'intervenant': instance.intervenant,
    };

_BookAuthorIntervenant _$BookAuthorIntervenantFromJson(
  Map<String, dynamic> json,
) => _BookAuthorIntervenant(
  slug: json['slug'] as String,
  name: json['name'] as String,
);

Map<String, dynamic> _$BookAuthorIntervenantToJson(
  _BookAuthorIntervenant instance,
) => <String, dynamic>{'slug': instance.slug, 'name': instance.name};

_BookTranslations _$BookTranslationsFromJson(Map<String, dynamic> json) =>
    _BookTranslations(
      title: json['title'] as String?,
      description: json['description'] as String?,
      category: json['category'] as String?,
    );

Map<String, dynamic> _$BookTranslationsToJson(_BookTranslations instance) =>
    <String, dynamic>{
      'title': instance.title,
      'description': instance.description,
      'category': instance.category,
    };

_Book _$BookFromJson(Map<String, dynamic> json) => _Book(
  id: json['id'] as String,
  slug: json['slug'] as String,
  title: json['title'] as String,
  format: json['format'] as String,
  translations: json['translations'] == null
      ? null
      : BookTranslations.fromJson(json['translations'] as Map<String, dynamic>),
  description: json['description'] as String?,
  coverUrl: json['coverUrl'] as String?,
  author: json['author'] == null
      ? null
      : BookAuthor.fromJson(json['author'] as Map<String, dynamic>),
  priceCents: (json['priceCents'] as num?)?.toDouble(),
  currency: json['currency'] as String?,
  isFree: json['isFree'] as bool?,
  hasFile: json['hasFile'] as bool?,
  hasSample: json['hasSample'] as bool?,
  downloadsCount: (json['downloadsCount'] as num?)?.toInt(),
  category: json['category'] as String?,
);

Map<String, dynamic> _$BookToJson(_Book instance) => <String, dynamic>{
  'id': instance.id,
  'slug': instance.slug,
  'title': instance.title,
  'format': instance.format,
  'translations': instance.translations,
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
