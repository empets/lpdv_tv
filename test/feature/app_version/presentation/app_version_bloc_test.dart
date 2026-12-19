import 'package:dartz/dartz.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/app_version/domaine/usecase/check_app_version_usecase.dart';
import 'package:lpdv_tv/feature/app_version/domaine/usecase/open_store_usecase.dart';
import 'package:lpdv_tv/feature/app_version/presentation/bloc/app_version_bloc.dart';
import 'package:lpdv_tv/feature/app_version/presentation/bloc/app_version_event.dart';
import 'package:lpdv_tv/feature/app_version/presentation/bloc/app_version_state.dart';
import 'package:mocktail/mocktail.dart';

class _MockCheck extends Mock implements CheckAppVersionUseCase {}

class _MockOpenStore extends Mock implements OpenStoreUsecase {}

void main() {
  setUpAll(() => registerFallbackValue(EmptyRequest()));

  late _MockCheck check;
  late _MockOpenStore openStore;
  late AppVersionBloc bloc;

  setUp(() {
    check = _MockCheck();
    openStore = _MockOpenStore();
    bloc = AppVersionBloc(
      checkAppVersionUseCase: check,
      openStoreUsecase: openStore,
    );
  });

  tearDown(() => bloc.close());

  blocTest<AppVersionBloc, AppVersionState>(
    'an outdated version blocks the app',
    build: () => bloc,
    setUp: () => when(() => check.call(any())).thenAnswer((_) async => const Right(true)),
    act: (bloc) => bloc.add(const AppVersionCheckRequested()),
    expect: () => const [AppVersionOutdated()],
  );

  blocTest<AppVersionBloc, AppVersionState>(
    'an up-to-date version does not block',
    build: () => bloc,
    setUp: () => when(() => check.call(any())).thenAnswer((_) async => const Right(false)),
    act: (bloc) => bloc.add(const AppVersionCheckRequested()),
    expect: () => const [AppVersionUpToDate()],
  );

  blocTest<AppVersionBloc, AppVersionState>(
    'a check error does not block',
    build: () => bloc,
    setUp: () => when(
      () => check.call(any()),
    ).thenAnswer((_) async => const Left(NetworkFailure(message: 'hors ligne'))),
    act: (bloc) => bloc.add(const AppVersionCheckRequested()),
    expect: () => const [AppVersionUpToDate()],
  );

  blocTest<AppVersionBloc, AppVersionState>(
    'a thrown error does not block',
    build: () => bloc,
    setUp: () => when(() => check.call(any())).thenThrow(StateError('panne')),
    act: (bloc) => bloc.add(const AppVersionCheckRequested()),
    expect: () => const [AppVersionUpToDate()],
  );

  blocTest<AppVersionBloc, AppVersionState>(
    'pressing update keeps the app blocked and opens the store',
    build: () => bloc,
    seed: () => const AppVersionOutdated(),
    setUp: () => when(
      () => openStore.call(any()),
    ).thenAnswer((_) async => const Right(true)),
    act: (bloc) => bloc.add(const AppVersionUpdatePressed()),
    expect: () => const [],
    verify: (_) => verify(() => openStore.call(any())).called(1),
  );

  blocTest<AppVersionBloc, AppVersionState>(
    'a store that cannot open keeps the app blocked',
    build: () => bloc,
    seed: () => const AppVersionOutdated(),
    setUp: () => when(
      () => openStore.call(any()),
    ).thenAnswer((_) async => const Right(false)),
    act: (bloc) => bloc.add(const AppVersionUpdatePressed()),
    expect: () => const [],
  );
}
