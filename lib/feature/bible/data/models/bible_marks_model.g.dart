// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bible_marks_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VerseRefModel _$VerseRefModelFromJson(Map<String, dynamic> json) =>
    _VerseRefModel(
      book: json['book'] as String?,
      chapter: (json['chapter'] as num?)?.toInt(),
      verse: (json['verse'] as num?)?.toInt(),
    );

Map<String, dynamic> _$VerseRefModelToJson(_VerseRefModel instance) =>
    <String, dynamic>{
      'book': instance.book,
      'chapter': instance.chapter,
      'verse': instance.verse,
    };

_BibleMarksModel _$BibleMarksModelFromJson(Map<String, dynamic> json) =>
    _BibleMarksModel(
      bookmarks: (json['bookmarks'] as List<dynamic>?)
          ?.map((e) => VerseRefModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$BibleMarksModelToJson(_BibleMarksModel instance) =>
    <String, dynamic>{'bookmarks': instance.bookmarks};

_BibleSearchResponseModel _$BibleSearchResponseModelFromJson(
  Map<String, dynamic> json,
) => _BibleSearchResponseModel(
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => BibleVerseModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  meta: json['meta'] == null
      ? null
      : BibleSearchMetaModel.fromJson(json['meta'] as Map<String, dynamic>),
);

Map<String, dynamic> _$BibleSearchResponseModelToJson(
  _BibleSearchResponseModel instance,
) => <String, dynamic>{'data': instance.data, 'meta': instance.meta};

_BibleSearchMetaModel _$BibleSearchMetaModelFromJson(
  Map<String, dynamic> json,
) => _BibleSearchMetaModel(
  total: (json['total'] as num?)?.toInt(),
  query: json['query'] as String?,
  translation: json['translation'] as String?,
);

Map<String, dynamic> _$BibleSearchMetaModelToJson(
  _BibleSearchMetaModel instance,
) => <String, dynamic>{
  'total': instance.total,
  'query': instance.query,
  'translation': instance.translation,
};
