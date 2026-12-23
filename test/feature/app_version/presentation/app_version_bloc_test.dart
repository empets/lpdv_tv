import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/app_version/data/local_service/app_update_dismissed_storage.dart';
import 'package:lpdv_tv/feature/app_version/domaine/entities/app_update_decision.dart';
import 'package:lpdv_tv/feature/app_version/domaine/entities/app_version.dart';
import 'package:lpdv_tv/feature/app_version/domaine/usecase/check_app_version_usecase.dart';
import 'package:lpdv_tv/feature/app_version/domaine/usecase/open_store_usecase.dart';
import 'package:lpdv_tv/feature/app_version/presentation/bloc/app_version_bloc.dart';
import 'package:lpdv_tv/feature/app_version/presentation/bloc/app_version_event.dart';
import 'package:lpdv_tv/feature/app_version/presentation/bloc/app_version_state.dart';
import 'package:mocktail/mocktail.dart';

class _MockCheck extends Mock implements CheckAppVersionUseCase {}

class _MockOpenStore extends Mock implements OpenStoreUsecase {}

class _MockDismissedStorage extends Mock implements AppUpdateDismissedStorage {}

void main() {
  setUpAll(() {
    registerFallbackValue(EmptyRequest());
    registerFallbackValue('');
  });

  late _MockCheck check;
  late _MockOpenStore openStore;
  late _MockDismissedStorage dismissedStorage;
  late AppVersionBloc bloc;

  setUp(() {
    check = _MockCheck();
    openStore = _MockOpenStore();
    dismissedStorage = _MockDismissedStorage();
    bloc = AppVersionBloc(
      checkAppVersionUseCase: check,
      openStoreUsecase: openStore,
      dismissedStorage: dismissedStorage,
    );
  });

  tearDown(() => bloc.close());

  void stubDecision(AppUpdateDecision decision) {
    when(() => check.call(any())).thenAnswer((_) async => Right(decision));
  }

  blocTest<AppVersionBloc, AppVersionState>(
    'a required update blocks the app',
    build: () => bloc,
    setUp: () => stubDecision(
      const AppUpdateDecision.required(storeUrl: 'https://store.example/app'),
    ),
    act: (bloc) => bloc.add(const AppVersionCheckRequested()),
    expect: () => const [AppVersionOutdated()],
  );

  blocTest<AppVersionBloc, AppVersionState>(
    'an optional update emits the optional state',
    build: () => bloc,
    setUp: () => stubDecision(
      const AppUpdateDecision.optional(
        latestVersion: AppVersion(1, 4, 0),
        storeUrl: 'https://store.example/app',
      ),
    ),
    act: (bloc) => bloc.add(const AppVersionCheckRequested()),
    expect: () => const [AppVersionOptionalUpdate(AppVersion(1, 4, 0))],
  );

  blocTest<AppVersionBloc, AppVersionState>(
    'an up-to-date version does not block',
    build: () => bloc,
    setUp: () => stubDecision(const AppUpdateDecision.none()),
    act: (bloc) => bloc.add(const AppVersionCheckRequested()),
    expect: () => const [AppVersionUpToDate()],
  );

  blocTest<AppVersionBloc, AppVersionState>(
    'a check error does not block',
    build: () => bloc,
    setUp: () => when(
      () => check.call(any()),
    ).thenAnswer((_) async => const Left(NetworkFailure(message: 'offline'))),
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
      () => openStore.call(storeUrl: null),
    ).thenAnswer((_) async => const Right(true)),
    act: (bloc) => bloc.add(const AppVersionUpdatePressed()),
    expect: () => const [],
    verify: (_) => verify(() => openStore.call(storeUrl: null)).called(1),
  );

  blocTest<AppVersionBloc, AppVersionState>(
    'dismissing an optional update persists the version and closes it',
    build: () => bloc,
    seed: () => const AppVersionOptionalUpdate(AppVersion(1, 4, 0)),
    setUp: () => when(
      () => dismissedStorage.markDismissed('1.4.0'),
    ).thenAnswer((_) async {}),
    act: (bloc) => bloc.add(const AppVersionDismissed()),
    expect: () => const [AppVersionUpToDate()],
    verify: (_) =>
        verify(() => dismissedStorage.markDismissed('1.4.0')).called(1),
  );

  blocTest<AppVersionBloc, AppVersionState>(
    'pressing update on an optional update dismisses it and opens the store',
    build: () => bloc,
    seed: () => const AppVersionOptionalUpdate(AppVersion(1, 4, 0)),
    setUp: () {
      when(
        () => dismissedStorage.markDismissed('1.4.0'),
      ).thenAnswer((_) async {});
      when(
        () => openStore.call(storeUrl: null),
      ).thenAnswer((_) async => const Right(true));
    },
    act: (bloc) => bloc.add(const AppVersionUpdatePressed()),
    expect: () => const [AppVersionUpToDate()],
    verify: (_) {
      verify(() => dismissedStorage.markDismissed('1.4.0')).called(1);
      verify(() => openStore.call(storeUrl: null)).called(1);
    },
  );

  blocTest<AppVersionBloc, AppVersionState>(
    'a storage write failure still dismisses the optional update',
    build: () => bloc,
    seed: () => const AppVersionOptionalUpdate(AppVersion(1, 4, 0)),
    setUp: () => when(
      () => dismissedStorage.markDismissed(any()),
    ).thenThrow(StateError('storage')),
    act: (bloc) => bloc.add(const AppVersionDismissed()),
    expect: () => const [AppVersionUpToDate()],
  );
}
