import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/model/api/api_error.dart';
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/core/model/error/exception.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/bible/data/models/bible_book_model.dart';
import 'package:lpdv_tv/feature/bible/data/models/bible_chapter_model.dart';
import 'package:lpdv_tv/feature/bible/data/models/bible_marks_model.dart';
import 'package:lpdv_tv/feature/bible/data/models/bible_translation_model.dart';
import 'package:lpdv_tv/feature/bible/data/models/bible_verse_model.dart';
import 'package:lpdv_tv/feature/bible/data/models/reading_plan_models.dart';
import 'package:lpdv_tv/feature/bible/data/remote_service/bible_remote_service.dart';
import 'package:lpdv_tv/feature/bible/data/repository/bible_repository_impl.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_book.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_verse.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/verse_ref.dart';
import 'package:mocktail/mocktail.dart';

class _MockBibleRemoteService extends Mock implements BibleRemoteService {}

void main() {
  late _MockBibleRemoteService remote;
  late BibleRepositoryImpl repository;

  setUp(() {
    remote = _MockBibleRemoteService();
    repository = BibleRepositoryImpl(remote);
  });

  test('getTranslations maps models to domain', () async {
    when(() => remote.getTranslations()).thenAnswer(
      (_) async => Success([
        BibleTranslationModel(
          id: 't1',
          code: 'LSG',
          name: 'Louis Segond',
          language: 'fr',
          isDefault: true,
        ),
      ]),
    );

    final result = await repository.getTranslations();

    final translations = result.getOrElse(() => throw StateError('failed'));
    expect(translations.single.code, 'LSG');
    expect(translations.single.isDefault, isTrue);
  });

  test('getBooks forwards params and maps books', () async {
    when(
      () => remote.getBooks(translation: 'LSG', lang: 'fr'),
    ).thenAnswer(
      (_) async => Success([
        BibleBookModel(
          book: 'JHN',
          bookOrder: 43,
          versesCount: 879,
          name: 'Jean',
          testament: 'NT',
        ),
      ]),
    );

    final result = await repository.getBooks(translation: 'LSG', lang: 'fr');

    final books = result.getOrElse(() => throw StateError('failed'));
    expect(books.single.displayName, 'Jean');
    expect(books.single.testament, 'NT');
  });

  test('getChapters forwards params and maps chapters', () async {
    when(
      () => remote.getChapters('JHN', translation: 'LSG'),
    ).thenAnswer(
      (_) async => Success([
        BibleChapterModel(chapter: 1, versesCount: 51),
      ]),
    );

    final result = await repository.getChapters('JHN', translation: 'LSG');

    expect(
      result.getOrElse(() => throw StateError('failed')).single.versesCount,
      51,
    );
  });

  test('getVerses forwards params and maps verses', () async {
    when(
      () => remote.getVerses('JHN', 1, translation: 'LSG'),
    ).thenAnswer(
      (_) async => Success([
        BibleVerseModel(
          id: 'v1',
          translationCode: 'LSG',
          book: 'JHN',
          bookOrder: 43,
          chapter: 1,
          verse: 1,
          text: 'Au commencement',
        ),
      ]),
    );

    final result = await repository.getVerses('JHN', 1, translation: 'LSG');

    final verse = result.getOrElse(() => throw StateError('failed')).single;
    expect(verse.reference, 'JHN 1:1');
    expect(verse.text, 'Au commencement');
  });

  test('searchVerses maps data and meta to a search page', () async {
    when(
      () => remote.searchVerses(
        query: 'parole',
        translation: 'LSG',
        page: 1,
        lang: 'fr',
      ),
    ).thenAnswer(
      (_) async => Success(
        BibleSearchResponseModel(
          data: [
            BibleVerseModel(
              id: 'v1',
              translationCode: 'LSG',
              book: 'JHN',
              chapter: 1,
              verse: 1,
              text: 'Parole',
            ),
          ],
          meta: BibleSearchMetaModel(total: 25),
        ),
      ),
    );

    final result = await repository.searchVerses(
      query: 'parole',
      translation: 'LSG',
      page: 1,
      lang: 'fr',
    );

    final page = result.getOrElse(() => throw StateError('failed'));
    expect(page.total, 25);
    expect(page.verses.single.reference, 'JHN 1:1');
  });

  test('getVerseOfTheDay maps the verse', () async {
    when(
      () => remote.getVerseOfTheDay(lang: 'fr'),
    ).thenAnswer(
      (_) async => Success(
        BibleVerseModel(
          id: 'v1',
          translationCode: 'LSG',
          book: 'JHN',
          chapter: 3,
          verse: 16,
          text: 'Car Dieu a tant aimé',
        ),
      ),
    );

    final result = await repository.getVerseOfTheDay(lang: 'fr');

    expect(
      result.getOrElse(() => throw StateError('failed')).reference,
      'JHN 3:16',
    );
  });

  test('getMarks maps bookmarks', () async {
    when(() => remote.getMarks()).thenAnswer(
      (_) async => Success(
        BibleMarksModel(
          bookmarks: [VerseRefModel(book: 'JHN', chapter: 1, verse: 1)],
        ),
      ),
    );

    final result = await repository.getMarks();

    final marks = result.getOrElse(() => throw StateError('failed'));
    expect(marks.bookmarks.single.key, 'JHN:1:1');
  });

  test('setMark forwards params and returns unit', () async {
    when(
      () => remote.setMark(
        book: 'JHN',
        chapter: 1,
        verse: 1,
        bookmarked: true,
      ),
    ).thenAnswer((_) async => Success(unit));

    final result = await repository.setMark(
      book: 'JHN',
      chapter: 1,
      verse: 1,
      bookmarked: true,
    );

    expect(result, Right<Failure, Unit>(unit));
    verify(
      () => remote.setMark(
        book: 'JHN',
        chapter: 1,
        verse: 1,
        bookmarked: true,
      ),
    ).called(1);
  });

  test('getReadingPlans maps plans with progress', () async {
    when(() => remote.getReadingPlans()).thenAnswer(
      (_) async => Success([
        ReadingPlanSummaryModel(
          id: 'p1',
          slug: 'bible-en-1-an',
          title: 'La Bible en 1 an',
          durationDays: 365,
          progress: ReadingPlanSummaryProgressModel(
            currentDay: 12,
            completedCount: 11,
          ),
        ),
      ]),
    );

    final result = await repository.getReadingPlans();

    final plans = result.getOrElse(() => throw StateError('failed'));
    expect(plans.single.progress?.completedCount, 11);
    expect(plans.single.durationDays, 365);
  });

  test('getReadingPlan maps detail, days and references', () async {
    when(() => remote.getReadingPlan('bible-en-1-an')).thenAnswer(
      (_) async => Success(
        ReadingPlanDetailModel(
          id: 'p1',
          slug: 'bible-en-1-an',
          title: 'La Bible en 1 an',
          durationDays: 365,
          days: [
            ReadingPlanDayModel(
              dayNumber: 1,
              title: 'Jour 1',
              references: [
                ReadingPlanRefModel(book: 'GEN', chapters: '1-2'),
              ],
              notes: 'Note',
            ),
          ],
        ),
      ),
    );

    final result = await repository.getReadingPlan('bible-en-1-an');

    final detail = result.getOrElse(() => throw StateError('failed'));
    expect(detail.days.single.references.single.book, 'GEN');
    expect(detail.userProgress, isNull);
  });

  test('startReadingPlan maps the returned progress', () async {
    when(() => remote.startReadingPlan('bible-en-1-an')).thenAnswer(
      (_) async => Success(
        ReadingPlanProgressModel(currentDay: 1, completedDays: <int>[]),
      ),
    );

    final result = await repository.startReadingPlan('bible-en-1-an');

    expect(
      result.getOrElse(() => throw StateError('failed')).currentDay,
      1,
    );
  });

  test('markReadingPlanDay maps the returned progress', () async {
    when(
      () => remote.markReadingPlanDay('bible-en-1-an', 2),
    ).thenAnswer(
      (_) async => Success(
        ReadingPlanProgressModel(currentDay: 3, completedDays: [1, 2]),
      ),
    );

    final result = await repository.markReadingPlanDay('bible-en-1-an', 2);

    final progress = result.getOrElse(() => throw StateError('failed'));
    expect(progress.currentDay, 3);
    expect(progress.completedDays, [1, 2]);
  });

  test('maps remote failures to Left failures', () async {
    when(() => remote.getTranslations()).thenThrow(NetWorkException());

    final result = await repository.getTranslations();

    expect(result.isLeft(), isTrue);
    result.fold(
      (failure) => expect(failure, isA<NetworkFailure>()),
      (_) => fail('expected a failure'),
    );
  });

  test('maps invalid response payloads to a Left failure', () async {
    when(
      () => remote.getVerseOfTheDay(lang: 'fr'),
    ).thenAnswer(
      (_) async => Failed(ApiError(code: '500', message: 'invalide')),
    );

    final result = await repository.getVerseOfTheDay(lang: 'fr');

    expect(result.isLeft(), isTrue);
  });
}
