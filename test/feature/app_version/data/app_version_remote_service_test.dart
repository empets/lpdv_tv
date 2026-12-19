import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/feature/app_version/data/remote_service/app_version_node_reader.dart';
import 'package:lpdv_tv/feature/app_version/data/remote_service/app_version_remote_service_impl.dart';
import 'package:mocktail/mocktail.dart';

class _MockNodeReader extends Mock implements AppVersionNodeReader {}

void main() {
  late _MockNodeReader reader;
  late AppVersionRemoteServiceImpl service;

  setUp(() {
    reader = _MockNodeReader();
    service = AppVersionRemoteServiceImpl(reader);
  });

  test('returns the required version when the update is required', () async {
    when(
      () => reader.call(),
    ).thenAnswer(
      (_) async => {'isRequiredToUpdate': true, 'requiredVersion': ' 1.3.0 '},
    );

    final result = await service.getMinimumVersion();

    expect((result as Success<String?>).data, '1.3.0');
  });

  test('returns null when the update is not required', () async {
    when(
      () => reader.call(),
    ).thenAnswer(
      (_) async => {'isRequiredToUpdate': false, 'requiredVersion': '1.3.0'},
    );

    final result = await service.getMinimumVersion();

    expect((result as Success<String?>).data, isNull);
  });

  test('returns null when the node is absent', () async {
    when(() => reader.call()).thenAnswer((_) async => null);

    final result = await service.getMinimumVersion();

    expect((result as Success<String?>).data, isNull);
  });

  test('returns null when the key is empty or missing', () async {
    when(
      () => reader.call(),
    ).thenAnswer(
      (_) async => {'isRequiredToUpdate': true, 'requiredVersion': ''},
    );
    expect(
      ((await service.getMinimumVersion()) as Success<String?>).data,
      isNull,
    );

    when(
      () => reader.call(),
    ).thenAnswer((_) async => {'isRequiredToUpdate': true, 'other': '1.3.0'});
    expect(
      ((await service.getMinimumVersion()) as Success<String?>).data,
      isNull,
    );
  });

  test('returns an unreadable value as is for the caller to reject', () async {
    when(
      () => reader.call(),
    ).thenAnswer(
      (_) async => {'isRequiredToUpdate': true, 'requiredVersion': 'abc'},
    );

    final result = await service.getMinimumVersion();

    expect((result as Success<String?>).data, 'abc');
  });

  test('returns a failure when the read fails', () async {
    when(() => reader.call()).thenThrow(StateError('indisponible'));

    final result = await service.getMinimumVersion();

    expect(result, isA<Failed<String?>>());
  });
}
