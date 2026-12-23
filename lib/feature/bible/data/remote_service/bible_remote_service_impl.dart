import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';

import 'package:lpdv_tv/config/env.dart';
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/core/model/api/request_handler/api_request.dart';
import 'package:lpdv_tv/feature/bible/data/models/bible_book_model.dart';
import 'package:lpdv_tv/feature/bible/data/models/bible_chapter_model.dart';
import 'package:lpdv_tv/feature/bible/data/models/bible_marks_model.dart';
import 'package:lpdv_tv/feature/bible/data/models/bible_translation_model.dart';
import 'package:lpdv_tv/feature/bible/data/models/bible_verse_model.dart';
import 'package:lpdv_tv/feature/bible/data/models/reading_plan_models.dart';
import 'package:lpdv_tv/feature/bible/data/remote_service/bible_remote_service.dart';

/// Appels HTTP bruts de la Bible et des plans de lecture.
///
/// Les headers (`Content-Type`, `Accept`, `Authorization`) sont posés par
/// l'intercepteur auth : aucun header n'est déclaré ici.
@LazySingleton(as: BibleRemoteService)
class BibleRemoteServiceImpl implements BibleRemoteService {
  BibleRemoteServiceImpl(this.httpClient);

  final http.Client httpClient;

  String _endpoint(String path, Map<String, String> query) {
    final filtered = Map<String, String>.fromEntries(
      query.entries.where((entry) => entry.value.trim().isNotEmpty),
    );
    if (filtered.isEmpty) return path;
    return '$path?${Uri(queryParameters: filtered).query}';
  }

  @override
  Future<ApiResult<List<BibleTranslationModel>>> getTranslations() {
    return getRequest<List<BibleTranslationModel>>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'bible/translations',
      fromJson: (items) => (items as List)
          .map(
            (item) =>
                BibleTranslationModel.fromJson(item as Map<String, dynamic>),
          )
          .toList(),
      isPosRequest: false,
    );
  }

  @override
  Future<ApiResult<List<BibleBookModel>>> getBooks({
    String? translation,
    String? lang,
  }) {
    return getRequest<List<BibleBookModel>>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: _endpoint('bible/books', {
        'translation': translation ?? '',
        'lang': lang ?? '',
      }),
      fromJson: (items) => (items as List)
          .map((item) => BibleBookModel.fromJson(item as Map<String, dynamic>))
          .toList(),
      isPosRequest: false,
    );
  }

  @override
  Future<ApiResult<List<BibleChapterModel>>> getChapters(
    String book, {
    String? translation,
  }) {
    return getRequest<List<BibleChapterModel>>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: _endpoint('bible/$book/chapters', {
        'translation': translation ?? '',
      }),
      fromJson: (items) => (items as List)
          .map(
            (item) =>
                BibleChapterModel.fromJson(item as Map<String, dynamic>),
          )
          .toList(),
      isPosRequest: false,
    );
  }

  @override
  Future<ApiResult<List<BibleVerseModel>>> getVerses(
    String book,
    int chapter, {
    String? translation,
  }) {
    return getRequest<List<BibleVerseModel>>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: _endpoint('bible/$book/$chapter', {
        'translation': translation ?? '',
      }),
      fromJson: BibleVerseModel.listFromJson,
      isPosRequest: false,
    );
  }

  @override
  Future<ApiResult<BibleSearchResponseModel>> searchVerses({
    required String query,
    String? translation,
    int? page,
    String? lang,
  }) {
    return getRequest<BibleSearchResponseModel>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: _endpoint('bible/search', {
        'q': query,
        'translation': translation ?? '',
        'page': page == null ? '' : '$page',
        'lang': lang ?? '',
      }),
      fromJson: (items) =>
          BibleSearchResponseModel.fromJson(items as Map<String, dynamic>),
      isPosRequest: false,
    );
  }

  @override
  Future<ApiResult<BibleVerseModel>> getVerseOfTheDay({
    String? translation,
    String? lang,
  }) {
    return getRequest<BibleVerseModel>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: _endpoint('bible/verse-of-the-day', {
        'translation': translation ?? '',
        'lang': lang ?? '',
      }),
      fromJson: (items) =>
          BibleVerseModel.fromJson(items as Map<String, dynamic>),
      isPosRequest: false,
    );
  }

  @override
  Future<ApiResult<BibleMarksModel>> getMarks() {
    return getRequest<BibleMarksModel>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'bible/marks',
      fromJson: (items) =>
          BibleMarksModel.fromJson(items as Map<String, dynamic>),
      isPosRequest: false,
    );
  }

  @override
  Future<ApiResult<Unit>> setMark({
    required String book,
    required int chapter,
    required int verse,
    required bool bookmarked,
  }) {
    return putRequest<Unit>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'bible/marks',
      body: {
        'book': book,
        'chapter': chapter,
        'verse': verse,
        'bookmarked': bookmarked,
      },
      fromJson: (_) => unit,
      ignoreResponseBody: true,
    );
  }

  @override
  Future<ApiResult<List<ReadingPlanSummaryModel>>> getReadingPlans() {
    return getRequest<List<ReadingPlanSummaryModel>>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'reading-plans',
      fromJson: (items) => (items as List)
          .map(
            (item) =>
                ReadingPlanSummaryModel.fromJson(item as Map<String, dynamic>),
          )
          .toList(),
      isPosRequest: false,
    );
  }

  @override
  Future<ApiResult<ReadingPlanDetailModel>> getReadingPlan(String slug) {
    return getRequest<ReadingPlanDetailModel>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'reading-plans/$slug',
      fromJson: (items) =>
          ReadingPlanDetailModel.fromJson(items as Map<String, dynamic>),
      isPosRequest: false,
    );
  }

  @override
  Future<ApiResult<ReadingPlanProgressModel>> startReadingPlan(String slug) {
    return postRequest<ReadingPlanProgressModel>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'reading-plans/$slug/start',
      body: const <String, dynamic>{},
      fromJson: (items) =>
          ReadingPlanProgressModel.fromJson(items as Map<String, dynamic>),
    );
  }

  @override
  Future<ApiResult<ReadingPlanProgressModel>> markReadingPlanDay(
    String slug,
    int day,
  ) {
    return postRequest<ReadingPlanProgressModel>(
      client: httpClient,
      baseUrl: AppConfig.baseUrl,
      endpoint: 'reading-plans/$slug/progress',
      body: {'day': day},
      fromJson: (items) =>
          ReadingPlanProgressModel.fromJson(items as Map<String, dynamic>),
    );
  }
}
