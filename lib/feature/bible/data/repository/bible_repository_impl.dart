import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/core/model/api/request_handler/request_handler.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/bible/data/models/bible_book_model.dart';
import 'package:lpdv_tv/feature/bible/data/models/bible_chapter_model.dart';
import 'package:lpdv_tv/feature/bible/data/models/bible_marks_model.dart';
import 'package:lpdv_tv/feature/bible/data/models/bible_translation_model.dart';
import 'package:lpdv_tv/feature/bible/data/models/bible_verse_model.dart';
import 'package:lpdv_tv/feature/bible/data/models/reading_plan_models.dart';
import 'package:lpdv_tv/feature/bible/data/remote_service/bible_remote_service.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_book.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_chapter.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_marks.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_search_page.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_translation.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_verse.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/reading_plan_detail.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/reading_plan_progress.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/reading_plan_summary.dart';
import 'package:lpdv_tv/feature/bible/domaine/repository/bible_repository.dart';

@LazySingleton(as: BibleRepository)
class BibleRepositoryImpl implements BibleRepository {
  BibleRepositoryImpl(this._remoteService);

  final BibleRemoteService _remoteService;

  @override
  Future<Either<Failure, List<BibleTranslation>>> getTranslations() =>
      handlerRequestMapToDomain(
        request: _remoteService.getTranslations,
        mapping: (models) =>
            models.map(BibleTranslationModel.toDomain).toList(),
      );

  @override
  Future<Either<Failure, List<BibleBook>>> getBooks({
    String? translation,
    String? lang,
  }) => handlerRequestMapToDomain(
    request: () =>
        _remoteService.getBooks(translation: translation, lang: lang),
    mapping: (models) => models.map(BibleBookModel.toDomain).toList(),
  );

  @override
  Future<Either<Failure, List<BibleChapter>>> getChapters(
    String book, {
    String? translation,
  }) => handlerRequestMapToDomain(
    request: () => _remoteService.getChapters(book, translation: translation),
    mapping: (models) => models.map(BibleChapterModel.toDomain).toList(),
  );

  @override
  Future<Either<Failure, List<BibleVerse>>> getVerses(
    String book,
    int chapter, {
    String? translation,
  }) => handlerRequestMapToDomain(
    request: () =>
        _remoteService.getVerses(book, chapter, translation: translation),
    mapping: (models) => models.map(BibleVerseModel.toDomain).toList(),
  );

  @override
  Future<Either<Failure, BibleSearchPage>> searchVerses({
    required String query,
    String? translation,
    int? page,
    String? lang,
  }) => handlerRequestMapToDomain(
    request: () => _remoteService.searchVerses(
      query: query,
      translation: translation,
      page: page,
      lang: lang,
    ),
    mapping: BibleSearchResponseModel.toDomain,
  );

  @override
  Future<Either<Failure, BibleVerse>> getVerseOfTheDay({
    String? translation,
    String? lang,
  }) => handlerRequestMapToDomain(
    request: () => _remoteService.getVerseOfTheDay(
      translation: translation,
      lang: lang,
    ),
    mapping: BibleVerseModel.toDomain,
  );

  @override
  Future<Either<Failure, BibleMarks>> getMarks() =>
      handlerRequestMapToDomain(
        request: _remoteService.getMarks,
        mapping: BibleMarksModel.toDomain,
      );

  @override
  Future<Either<Failure, Unit>> setMark({
    required String book,
    required int chapter,
    required int verse,
    required bool bookmarked,
  }) => handlerRequestMapToDomain(
    request: () => _remoteService.setMark(
      book: book,
      chapter: chapter,
      verse: verse,
      bookmarked: bookmarked,
    ),
    mapping: (unitValue) => unitValue,
  );

  @override
  Future<Either<Failure, List<ReadingPlanSummary>>> getReadingPlans() =>
      handlerRequestMapToDomain(
        request: _remoteService.getReadingPlans,
        mapping: (models) =>
            models.map(ReadingPlanSummaryModel.toDomain).toList(),
      );

  @override
  Future<Either<Failure, ReadingPlanDetail>> getReadingPlan(String slug) =>
      handlerRequestMapToDomain(
        request: () => _remoteService.getReadingPlan(slug),
        mapping: ReadingPlanDetailModel.toDomain,
      );

  @override
  Future<Either<Failure, ReadingPlanProgress>> startReadingPlan(String slug) =>
      handlerRequestMapToDomain(
        request: () => _remoteService.startReadingPlan(slug),
        mapping: ReadingPlanProgressModel.toDomain,
      );

  @override
  Future<Either<Failure, ReadingPlanProgress>> markReadingPlanDay(
    String slug,
    int day,
  ) => handlerRequestMapToDomain(
    request: () => _remoteService.markReadingPlanDay(slug, day),
    mapping: ReadingPlanProgressModel.toDomain,
  );
}
