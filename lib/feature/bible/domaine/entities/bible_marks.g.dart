// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bible_marks.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BibleMarks _$BibleMarksFromJson(Map<String, dynamic> json) => _BibleMarks(
  bookmarks:
      (json['bookmarks'] as List<dynamic>?)
          ?.map((e) => VerseRef.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <VerseRef>[],
);

Map<String, dynamic> _$BibleMarksToJson(_BibleMarks instance) =>
    <String, dynamic>{'bookmarks': instance.bookmarks};
