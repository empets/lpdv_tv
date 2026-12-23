import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_verse.dart';
import 'package:lpdv_tv/feature/bible/domaine/repository/bible_repository.dart';
import 'package:lpdv_tv/feature/bible/domaine/usecase/get_verse_of_the_day_usecase.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/verse_of_the_day_bloc.dart';
import 'package:mocktail/mocktail.dart';

class _MockBibleRepository extends Mock implements BibleRepository {}

BibleVerse _verse({String id = 'v1', String text = 'Car Dieu a tant aimé'}) =>
    BibleVerse(
      id: id,
      translationCode: 'LSG',
      book: 'JHN',
      chapter: 3,
      verse: 16,
      text: text,
    );

void main() {
  late _MockBibleRepository repository;

  setUp(() => repository = _MockBibleRepository());

  VerseOfTheDayBloc createBloc() => VerseOfTheDayBloc(
    getVerseOfTheDayUsecase: GetVerseOfTheDayUsecase(repository),
  );

  blocTest<VerseOfTheDayBloc, ApiState<BibleVerse?>>(
    'loads the verse of the day in french',
    build: () {
      when(
        () => repository.getVerseOfTheDay(
          translation: null,
          lang: 'fr',
        ),
      ).thenAnswer((_) async => Right(_verse()));
      return createBloc();
    },
    act: (bloc) => bloc.add(const FetchVerseOfTheDayEvent()),
    expect: () => [
      const ApiState<BibleVerse?>.load(),
      isA<SuccessState<BibleVerse?>>().having(
        (state) => state.data?.reference,
        'reference',
        'JHN 3:16',
      ),
    ],
  );

  blocTest<VerseOfTheDayBloc, ApiState<BibleVerse?>>(
    'reports a failure when the API fails',
    build: () {
      when(
        () => repository.getVerseOfTheDay(
          translation: null,
          lang: 'fr',
        ),
      ).thenAnswer(
        (_) async => const Left(NetworkFailure(message: 'Réseau')),
      );
      return createBloc();
    },
    act: (bloc) => bloc.add(const FetchVerseOfTheDayEvent()),
    expect: () => [
      const ApiState<BibleVerse?>.load(),
      isA<FailedState<BibleVerse?>>().having(
        (state) => state.message,
        'message',
        'Réseau',
      ),
    ],
  );

  blocTest<VerseOfTheDayBloc, ApiState<BibleVerse?>>(
    'reports a failure when the payload is invalid/empty',
    build: () {
      when(
        () => repository.getVerseOfTheDay(
          translation: null,
          lang: 'fr',
        ),
      ).thenAnswer((_) async => Right(_verse(id: '', text: '  ')));
      return createBloc();
    },
    act: (bloc) => bloc.add(const FetchVerseOfTheDayEvent()),
    expect: () => [
      const ApiState<BibleVerse?>.load(),
      isA<FailedState<BibleVerse?>>(),
    ],
  );
}
