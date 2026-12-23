import 'package:dartz/dartz.dart';

import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_book.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_chapter.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_marks.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_search_page.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_translation.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_verse.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/reading_plan_detail.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/reading_plan_progress.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/reading_plan_summary.dart';

/// Accès domaine à la Bible et aux plans de lecture.
abstract class BibleRepository {
  Future<Either<Failure, List<BibleTranslation>>> getTranslations();

  Future<Either<Failure, List<BibleBook>>> getBooks({
    String? translation,
    String? lang,
  });

  Future<Either<Failure, List<BibleChapter>>> getChapters(
    String book, {
    String? translation,
  });

  Future<Either<Failure, List<BibleVerse>>> getVerses(
    String book,
    int chapter, {
    String? translation,
  });

  Future<Either<Failure, BibleSearchPage>> searchVerses({
    required String query,
    String? translation,
    int? page,
    String? lang,
  });

  Future<Either<Failure, BibleVerse>> getVerseOfTheDay({
    String? translation,
    String? lang,
  });

  Future<Either<Failure, BibleMarks>> getMarks();

  Future<Either<Failure, Unit>> setMark({
    required String book,
    required int chapter,
    required int verse,
    required bool bookmarked,
  });

  Future<Either<Failure, List<ReadingPlanSummary>>> getReadingPlans();

  Future<Either<Failure, ReadingPlanDetail>> getReadingPlan(String slug);

  Future<Either<Failure, ReadingPlanProgress>> startReadingPlan(String slug);

  Future<Either<Failure, ReadingPlanProgress>> markReadingPlanDay(
    String slug,
    int day,
  );
}
