import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/app_version/data/app_version_info.dart';
import 'package:lpdv_tv/feature/app_version/data/local_service/app_update_dismissed_storage.dart';
import 'package:lpdv_tv/feature/app_version/domaine/entities/app_update_decision.dart';
import 'package:lpdv_tv/feature/app_version/domaine/entities/app_version.dart';
import 'package:lpdv_tv/feature/app_version/domaine/entities/app_version_policy.dart';
import 'package:lpdv_tv/feature/app_version/domaine/repository/app_version_repository.dart';
import 'package:lpdv_tv/feature/app_version/domaine/usecase/check_app_version_usecase.dart';
import 'package:lpdv_tv/feature/app_version/domaine/usecase/open_store_usecase.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements AppVersionRepository {}

class _MockVersionInfo extends Mock implements AppVersionInfo {}

class _MockDismissedStorage extends Mock implements AppUpdateDismissedStorage {}

class _MockLauncher extends Mock implements StoreLauncher {}

void main() {
  setUpAll(() => registerFallbackValue(''));

  late _MockRepository repository;
  late _MockVersionInfo versionInfo;
  late _MockDismissedStorage dismissedStorage;

  setUp(() {
    repository = _MockRepository();
    versionInfo = _MockVersionInfo();
    dismissedStorage = _MockDismissedStorage();
  });

  Future<AppUpdateDecision> check() async {
    final useCase = CheckAppVersionUseCase(
      repository,
      versionInfo,
      dismissedStorage,
    );
    final result = await useCase.call(EmptyRequest());
    return result.getOrElse(() => const AppUpdateDecision.none());
  }

  void stubInstalled(String version) {
    when(
      () => versionInfo.installedVersion,
    ).thenAnswer((_) async => AppVersion.parse(version));
  }

  void stubPolicy(AppVersionPolicy policy) {
    when(
      () => repository.getVersionPolicy(),
    ).thenAnswer((_) async => Right(policy));
  }

  group('CheckAppVersionUseCase', () {
    test('required update wins over optional latest version', () async {
      stubInstalled('1.2.0');
      stubPolicy(
        const AppVersionPolicy(
          isRequiredToUpdate: true,
          requiredVersion: AppVersion(1, 3, 0),
          latestVersion: AppVersion(2, 0, 0),
          storeUrl: 'https://store.example/app',
        ),
      );

      expect(
        await check(),
        const AppUpdateDecision.required(storeUrl: 'https://store.example/app'),
      );
      verifyNever(() => dismissedStorage.getDismissedVersion());
    });

    test('installed equal to required version is not blocked', () async {
      stubInstalled('1.3.0');
      stubPolicy(
        const AppVersionPolicy(
          isRequiredToUpdate: true,
          requiredVersion: AppVersion(1, 3, 0),
        ),
      );

      expect(await check(), const AppUpdateDecision.none());
    });

    test('optional update is returned when latest is newer', () async {
      stubInstalled('1.2.0');
      stubPolicy(
        const AppVersionPolicy(
          latestVersion: AppVersion(1, 4, 0),
          storeUrl: 'https://store.example/app',
        ),
      );
      when(
        () => dismissedStorage.getDismissedVersion(),
      ).thenAnswer((_) async => null);

      expect(
        await check(),
        const AppUpdateDecision.optional(
          latestVersion: AppVersion(1, 4, 0),
          storeUrl: 'https://store.example/app',
        ),
      );
    });

    test(
      'optional update is skipped when this latest version was dismissed',
      () async {
        stubInstalled('1.2.0');
        stubPolicy(const AppVersionPolicy(latestVersion: AppVersion(1, 4, 0)));
        when(
          () => dismissedStorage.getDismissedVersion(),
        ).thenAnswer((_) async => '1.4.0');

        expect(await check(), const AppUpdateDecision.none());
      },
    );

    test(
      'a newer latest version is shown again after an older dismissal',
      () async {
        stubInstalled('1.2.0');
        stubPolicy(const AppVersionPolicy(latestVersion: AppVersion(1, 5, 0)));
        when(
          () => dismissedStorage.getDismissedVersion(),
        ).thenAnswer((_) async => '1.4.0');

        expect(
          await check(),
          const AppUpdateDecision.optional(latestVersion: AppVersion(1, 5, 0)),
        );
      },
    );

    test('numeric comparison treats 1.10.0 as newer than 1.9.0', () async {
      stubInstalled('1.10.0');
      stubPolicy(const AppVersionPolicy(latestVersion: AppVersion(1, 9, 0)));

      expect(await check(), const AppUpdateDecision.none());
      verifyNever(() => dismissedStorage.getDismissedVersion());
    });

    test('required update ignores any previous dismissal', () async {
      stubInstalled('1.2.0');
      stubPolicy(
        const AppVersionPolicy(
          isRequiredToUpdate: true,
          requiredVersion: AppVersion(1, 3, 0),
          latestVersion: AppVersion(1, 4, 0),
        ),
      );
      when(
        () => dismissedStorage.getDismissedVersion(),
      ).thenAnswer((_) async => '1.4.0');

      expect(await check(), const AppUpdateDecision.required());
    });

    test('no latest version means no optional update', () async {
      stubInstalled('1.0.0');
      stubPolicy(const AppVersionPolicy(requiredVersion: AppVersion(1, 3, 0)));

      expect(await check(), const AppUpdateDecision.none());
    });

    test('unreadable installed version does not read the policy', () async {
      when(() => versionInfo.installedVersion).thenAnswer((_) async => null);

      expect(await check(), const AppUpdateDecision.none());
      verifyNever(() => repository.getVersionPolicy());
    });

    test('a remote error is fail-open', () async {
      stubInstalled('1.0.0');
      when(() => repository.getVersionPolicy()).thenAnswer(
        (_) async => const Left(NetworkFailure(message: 'hors ligne')),
      );

      expect(await check(), const AppUpdateDecision.none());
    });

    test(
      'a dismissed storage error still allows the optional update',
      () async {
        stubInstalled('1.2.0');
        stubPolicy(const AppVersionPolicy(latestVersion: AppVersion(1, 4, 0)));
        when(
          () => dismissedStorage.getDismissedVersion(),
        ).thenThrow(StateError('storage'));

        expect(
          await check(),
          const AppUpdateDecision.optional(latestVersion: AppVersion(1, 4, 0)),
        );
      },
    );
  });

  group('OpenStoreUsecase', () {
    test('passes the policy store URL to the launcher', () async {
      final launcher = _MockLauncher();
      when(() => launcher.call(any())).thenAnswer((_) async => true);

      final result = await OpenStoreUsecase(
        launcher,
      ).call(storeUrl: 'https://store.example/app');

      expect(result, const Right(true));
      verify(() => launcher.call('https://store.example/app')).called(1);
    });

    test('returns false when launch throws', () async {
      final launcher = _MockLauncher();
      when(() => launcher.call(any())).thenThrow(StateError('aucun store'));

      final result = await OpenStoreUsecase(launcher).call();

      expect(result, const Right(false));
    });
  });
}
