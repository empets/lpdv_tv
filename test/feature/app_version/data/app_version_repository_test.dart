import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/model/api/api_error.dart';
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/app_version/data/models/app_version_policy_model.dart';
import 'package:lpdv_tv/feature/app_version/data/remote_service/app_version_remote_service.dart';
import 'package:lpdv_tv/feature/app_version/data/repository/app_version_repository_impl.dart';
import 'package:lpdv_tv/feature/app_version/domaine/entities/app_version.dart';
import 'package:lpdv_tv/feature/app_version/domaine/entities/app_version_policy.dart';
import 'package:mocktail/mocktail.dart';

class _MockRemoteService extends Mock implements AppVersionRemoteService {}

void main() {
  late _MockRemoteService remoteService;
  late AppVersionRepositoryImpl repository;

  setUp(() {
    remoteService = _MockRemoteService();
    repository = AppVersionRepositoryImpl(remoteService);
  });

  test('maps a complete policy and parses versions', () async {
    when(() => remoteService.getVersionPolicy()).thenAnswer(
      (_) async => Success(
        const AppVersionPolicyModel(
          isRequiredToUpdate: true,
          requiredVersion: '1.3.0',
          latestVersion: '1.4.0',
          storeUrl: 'https://store.example/app',
        ),
      ),
    );

    final result = await repository.getVersionPolicy();

    expect(
      result,
      const Right(
        AppVersionPolicy(
          isRequiredToUpdate: true,
          requiredVersion: AppVersion(1, 3, 0),
          latestVersion: AppVersion(1, 4, 0),
          storeUrl: 'https://store.example/app',
        ),
      ),
    );
  });

  test('ignores unreadable or missing versions', () async {
    when(() => remoteService.getVersionPolicy()).thenAnswer(
      (_) async => Success(
        const AppVersionPolicyModel(
          isRequiredToUpdate: false,
          requiredVersion: 'abc',
          latestVersion: 'def',
          storeUrl: 'https://store.example/app',
        ),
      ),
    );

    final result = await repository.getVersionPolicy();

    expect(
      result,
      const Right(
        AppVersionPolicy(
          isRequiredToUpdate: false,
          storeUrl: 'https://store.example/app',
        ),
      ),
    );
  });

  test('returns a failure when the remote service fails', () async {
    when(() => remoteService.getVersionPolicy()).thenAnswer(
      (_) async => ServerError<AppVersionPolicyModel>(
        ApiError(code: '503', message: 'Politique indisponible.'),
      ),
    );

    final result = await repository.getVersionPolicy();

    expect(result.fold((f) => f, (_) => null), isA<NetworkFailure>());
  });
}
