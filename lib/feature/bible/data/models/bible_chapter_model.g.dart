// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bible_chapter_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BibleChapterModel _$BibleChapterModelFromJson(Map<String, dynamic> json) =>
    _BibleChapterModel(
      chapter: (json['chapter'] as num?)?.toInt(),
      versesCount: (json['versesCount'] as num?)?.toInt(),
    );

Map<String, dynamic> _$BibleChapterModelToJson(_BibleChapterModel instance) =>
    <String, dynamic>{
      'chapter': instance.chapter,
      'versesCount': instance.versesCount,
    };
