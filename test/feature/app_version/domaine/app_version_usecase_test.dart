import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/core/model/usercase/usercase.dart';
import 'package:lpdv_tv/feature/app_version/data/app_version_info.dart';
import 'package:lpdv_tv/feature/app_version/domaine/entities/app_version.dart';
import 'package:lpdv_tv/feature/app_version/domaine/repository/app_version_repository.dart';
import 'package:lpdv_tv/feature/app_version/domaine/usecase/check_app_version_usecase.dart';
import 'package:lpdv_tv/feature/app_version/domaine/usecase/open_store_usecase.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements AppVersionRepository {}

class _MockVersionInfo extends Mock implements AppVersionInfo {}

class _MockLauncher extends Mock implements StoreLauncher {}

void main() {
  late _MockRepository repository;
  late _MockVersionInfo versionInfo;

  setUp(() {
    repository = _MockRepository();
    versionInfo = _MockVersionInfo();
  });

  Future<bool> check() => CheckAppVersionUseCase(
    repository,
    versionInfo,
  ).call(EmptyRequest()).then((r) => r.getOrElse(() => true));

  group('CheckAppVersionUseCase', () {
    test('an installed version below the minimum is outdated', () async {
      when(
        () => versionInfo.installedVersion,
      ).thenAnswer((_) async => AppVersion.parse('1.2.0'));
      when(
        () => repository.getMinimumVersion(),
      ).thenAnswer((_) async => const Right(AppVersion(1, 3, 0)));

      expect(await check(), isTrue);
    });

    test('an installed version equal to the minimum is up to date', () async {
      when(
        () => versionInfo.installedVersion,
      ).thenAnswer((_) async => AppVersion.parse('1.3.0'));
      when(
        () => repository.getMinimumVersion(),
      ).thenAnswer((_) async => const Right(AppVersion(1, 3, 0)));

      expect(await check(), isFalse);
    });

    test('an installed version above the minimum is up to date', () async {
      when(
        () => versionInfo.installedVersion,
      ).thenAnswer((_) async => AppVersion.parse('1.4.2'));
      when(
        () => repository.getMinimumVersion(),
      ).thenAnswer((_) async => const Right(AppVersion(1, 3, 0)));

      expect(await check(), isFalse);
    });

    test('no minimum version is up to date', () async {
      when(
        () => versionInfo.installedVersion,
      ).thenAnswer((_) async => AppVersion.parse('1.0.0'));
      when(
        () => repository.getMinimumVersion(),
      ).thenAnswer((_) async => const Right(null));

      expect(await check(), isFalse);
    });

    test('an unreadable minimum version is up to date', () async {
      when(
        () => versionInfo.installedVersion,
      ).thenAnswer((_) async => AppVersion.parse('1.0.0'));
      when(
        () => repository.getMinimumVersion(),
      ).thenAnswer((_) async => const Right(null));

      expect(await check(), isFalse);
    });

    test('an unreadable installed version is up to date', () async {
      when(() => versionInfo.installedVersion).thenAnswer((_) async => null);

      expect(await check(), isFalse);
      verifyNever(() => repository.getMinimumVersion());
    });

    test('a read error is up to date', () async {
      when(
        () => versionInfo.installedVersion,
      ).thenAnswer((_) async => AppVersion.parse('1.0.0'));
      when(() => repository.getMinimumVersion()).thenAnswer(
        (_) async => const Left(NetworkFailure(message: 'hors ligne')),
      );

      expect(await check(), isFalse);
    });
  });

  group('OpenStoreUsecase', () {
    test('returns whether the store was opened', () async {
      final launcher = _MockLauncher();
      when(() => launcher.call()).thenAnswer((_) async => true);
      expect(
        await OpenStoreUsecase(launcher).call(EmptyRequest()),
        const Right(true),
      );

      when(() => launcher.call()).thenAnswer((_) async => false);
      expect(
        await OpenStoreUsecase(launcher).call(EmptyRequest()),
        const Right(false),
      );
    });

    test('does not fail when the launch throws', () async {
      final launcher = _MockLauncher();
      when(() => launcher.call()).thenThrow(StateError('aucun store'));

      final result = await OpenStoreUsecase(launcher).call(EmptyRequest());

      expect(result, const Right(false));
    });
  });
}
