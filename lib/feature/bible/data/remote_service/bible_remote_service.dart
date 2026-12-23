import 'package:dartz/dartz.dart';

import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/feature/bible/data/models/bible_book_model.dart';
import 'package:lpdv_tv/feature/bible/data/models/bible_chapter_model.dart';
import 'package:lpdv_tv/feature/bible/data/models/bible_marks_model.dart';
import 'package:lpdv_tv/feature/bible/data/models/bible_translation_model.dart';
import 'package:lpdv_tv/feature/bible/data/models/bible_verse_model.dart';
import 'package:lpdv_tv/feature/bible/data/models/reading_plan_models.dart';

/// Appels HTTP bruts de la Bible et des plans de lecture.
abstract class BibleRemoteService {
  /// `GET /bible/translations`.
  Future<ApiResult<List<BibleTranslationModel>>> getTranslations();

  /// `GET /bible/books`.
  Future<ApiResult<List<BibleBookModel>>> getBooks({
    String? translation,
    String? lang,
  });

  /// `GET /bible/{book}/chapters`.
  Future<ApiResult<List<BibleChapterModel>>> getChapters(
    String book, {
    String? translation,
  });

  /// `GET /bible/{book}/{chapter}`.
  Future<ApiResult<List<BibleVerseModel>>> getVerses(
    String book,
    int chapter, {
    String? translation,
  });

  /// `GET /bible/search`.
  Future<ApiResult<BibleSearchResponseModel>> searchVerses({
    required String query,
    String? translation,
    int? page,
    String? lang,
  });

  /// `GET /bible/verse-of-the-day`.
  Future<ApiResult<BibleVerseModel>> getVerseOfTheDay({
    String? translation,
    String? lang,
  });

  /// `GET /bible/marks`.
  Future<ApiResult<BibleMarksModel>> getMarks();

  /// `PUT /bible/marks`.
  Future<ApiResult<Unit>> setMark({
    required String book,
    required int chapter,
    required int verse,
    required bool bookmarked,
  });

  /// `GET /reading-plans`.
  Future<ApiResult<List<ReadingPlanSummaryModel>>> getReadingPlans();

  /// `GET /reading-plans/{slug}`.
  Future<ApiResult<ReadingPlanDetailModel>> getReadingPlan(String slug);

  /// `POST /reading-plans/{slug}/start`.
  Future<ApiResult<ReadingPlanProgressModel>> startReadingPlan(String slug);

  /// `POST /reading-plans/{slug}/progress`.
  Future<ApiResult<ReadingPlanProgressModel>> markReadingPlanDay(
    String slug,
    int day,
  );
}
