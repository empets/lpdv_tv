// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bible_book_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BibleBookModel _$BibleBookModelFromJson(Map<String, dynamic> json) =>
    _BibleBookModel(
      book: json['book'] as String?,
      bookOrder: (json['bookOrder'] as num?)?.toInt(),
      versesCount: (json['versesCount'] as num?)?.toInt(),
      code: json['code'] as String?,
      name: json['name'] as String?,
      abbr: json['abbr'] as String?,
      order: (json['order'] as num?)?.toInt(),
      testament: json['testament'] as String?,
      section: json['section'] as String?,
      sectionCode: json['sectionCode'] as String?,
      chapters: (json['chapters'] as num?)?.toInt(),
    );

Map<String, dynamic> _$BibleBookModelToJson(_BibleBookModel instance) =>
    <String, dynamic>{
      'book': instance.book,
      'bookOrder': instance.bookOrder,
      'versesCount': instance.versesCount,
      'code': instance.code,
      'name': instance.name,
      'abbr': instance.abbr,
      'order': instance.order,
      'testament': instance.testament,
      'section': instance.section,
      'sectionCode': instance.sectionCode,
      'chapters': instance.chapters,
    };
