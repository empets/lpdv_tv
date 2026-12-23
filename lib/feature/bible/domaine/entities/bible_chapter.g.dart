// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bible_chapter.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BibleChapter _$BibleChapterFromJson(Map<String, dynamic> json) =>
    _BibleChapter(
      chapter: (json['chapter'] as num).toInt(),
      versesCount: (json['versesCount'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$BibleChapterToJson(_BibleChapter instance) =>
    <String, dynamic>{
      'chapter': instance.chapter,
      'versesCount': instance.versesCount,
    };
