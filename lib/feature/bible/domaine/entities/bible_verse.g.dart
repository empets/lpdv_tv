// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bible_verse.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BibleVerse _$BibleVerseFromJson(Map<String, dynamic> json) => _BibleVerse(
  id: json['id'] as String,
  translationCode: json['translationCode'] as String,
  book: json['book'] as String,
  chapter: (json['chapter'] as num).toInt(),
  verse: (json['verse'] as num).toInt(),
  text: json['text'] as String,
  bookOrder: (json['bookOrder'] as num?)?.toInt() ?? 0,
  bookCode: json['bookCode'] as String?,
);

Map<String, dynamic> _$BibleVerseToJson(_BibleVerse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'translationCode': instance.translationCode,
      'book': instance.book,
      'chapter': instance.chapter,
      'verse': instance.verse,
      'text': instance.text,
      'bookOrder': instance.bookOrder,
      'bookCode': instance.bookCode,
    };
