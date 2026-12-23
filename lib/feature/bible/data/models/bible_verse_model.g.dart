// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bible_verse_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BibleVerseModel _$BibleVerseModelFromJson(Map<String, dynamic> json) =>
    _BibleVerseModel(
      id: json['id'] as String?,
      translationCode: json['translationCode'] as String?,
      book: json['book'] as String?,
      bookCode: json['bookCode'] as String?,
      bookOrder: (json['bookOrder'] as num?)?.toInt(),
      chapter: (json['chapter'] as num?)?.toInt(),
      verse: (json['verse'] as num?)?.toInt(),
      text: json['text'] as String?,
    );

Map<String, dynamic> _$BibleVerseModelToJson(_BibleVerseModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'translationCode': instance.translationCode,
      'book': instance.book,
      'bookCode': instance.bookCode,
      'bookOrder': instance.bookOrder,
      'chapter': instance.chapter,
      'verse': instance.verse,
      'text': instance.text,
    };
