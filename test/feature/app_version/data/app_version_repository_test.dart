import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/model/api/api_error.dart';
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/app_version/data/repository/app_version_repository_impl.dart';
import 'package:lpdv_tv/feature/app_version/data/remote_service/app_version_remote_service.dart';
import 'package:lpdv_tv/feature/app_version/domaine/entities/app_version.dart';
import 'package:mocktail/mocktail.dart';

class _MockRemoteService extends Mock implements AppVersionRemoteService {}

void main() {
  late _MockRemoteService remoteService;
  late AppVersionRepositoryImpl repository;

  setUp(() {
    remoteService = _MockRemoteService();
    repository = AppVersionRepositoryImpl(remoteService);
  });

  test('returns the minimum version when it is present', () async {
    when(
      () => remoteService.getMinimumVersion(),
    ).thenAnswer((_) async => Success('1.3.0'));

    final result = await repository.getMinimumVersion();

    expect(result, const Right(AppVersion(1, 3, 0)));
  });

  test('returns null when there is no minimum version', () async {
    when(
      () => remoteService.getMinimumVersion(),
    ).thenAnswer((_) async => Success(null));

    final result = await repository.getMinimumVersion();

    expect(result, const Right(null));
  });

  test('returns null when the minimum version is unreadable', () async {
    when(
      () => remoteService.getMinimumVersion(),
    ).thenAnswer((_) async => Success('abc'));

    final result = await repository.getMinimumVersion();

    expect(result, const Right(null));
  });

  test('returns a failure when the remote service fails', () async {
    when(() => remoteService.getMinimumVersion()).thenAnswer(
      (_) async => ServerError<String?>(
        ApiError(code: '503', message: 'Version minimale indisponible.'),
      ),
    );

    final result = await repository.getMinimumVersion();

    expect(result.fold((f) => f, (_) => null), isA<NetworkFailure>());
  });
}
