// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verse_ref.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VerseRef _$VerseRefFromJson(Map<String, dynamic> json) => _VerseRef(
  book: json['book'] as String,
  chapter: (json['chapter'] as num).toInt(),
  verse: (json['verse'] as num).toInt(),
);

Map<String, dynamic> _$VerseRefToJson(_VerseRef instance) => <String, dynamic>{
  'book': instance.book,
  'chapter': instance.chapter,
  'verse': instance.verse,
};
