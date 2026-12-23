import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/feature/app_version/data/models/app_version_policy_model.dart';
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

  test('reads the full policy from the version_control node', () async {
    when(() => reader.call()).thenAnswer(
      (_) async => {
        'isRequiredToUpdate': true,
        'requiredVersion': ' 1.3.0 ',
        'latestVersion': ' 1.4.0 ',
        'storeUrl': ' https://play.google.com/store/apps/details?id=x ',
      },
    );

    final result = await service.getVersionPolicy();

    final policy = (result as Success<AppVersionPolicyModel>).data;
    expect(policy.isRequiredToUpdate, isTrue);
    expect(policy.requiredVersion, '1.3.0');
    expect(policy.latestVersion, '1.4.0');
    expect(policy.storeUrl, 'https://play.google.com/store/apps/details?id=x');
  });

  test(
    'reads latestVersion and storeUrl when update is not required',
    () async {
      when(() => reader.call()).thenAnswer(
        (_) async => {
          'isRequiredToUpdate': false,
          'requiredVersion': '1.3.0',
          'latestVersion': '1.4.0',
          'storeUrl': 'https://store.example/app',
        },
      );

      final result = await service.getVersionPolicy();

      final policy = (result as Success<AppVersionPolicyModel>).data;
      expect(policy.isRequiredToUpdate, isFalse);
      expect(policy.requiredVersion, '1.3.0');
      expect(policy.latestVersion, '1.4.0');
      expect(policy.storeUrl, 'https://store.example/app');
    },
  );

  test(
    'returns an empty policy when the node is absent or not a map',
    () async {
      when(() => reader.call()).thenAnswer((_) async => null);
      final absent =
          (await service.getVersionPolicy() as Success<AppVersionPolicyModel>)
              .data;
      expect(absent.isRequiredToUpdate, isFalse);
      expect(absent.requiredVersion, isNull);
      expect(absent.latestVersion, isNull);
      expect(absent.storeUrl, isNull);

      when(() => reader.call()).thenAnswer((_) async => 'invalid');
      final invalid =
          (await service.getVersionPolicy() as Success<AppVersionPolicyModel>)
              .data;
      expect(invalid.requiredVersion, isNull);
      expect(invalid.latestVersion, isNull);
    },
  );

  test('ignores empty or non-string values', () async {
    when(() => reader.call()).thenAnswer(
      (_) async => {
        'isRequiredToUpdate': true,
        'requiredVersion': '',
        'latestVersion': 42,
        'storeUrl': '   ',
      },
    );

    final policy =
        (await service.getVersionPolicy() as Success<AppVersionPolicyModel>)
            .data;
    expect(policy.requiredVersion, isNull);
    expect(policy.latestVersion, isNull);
    expect(policy.storeUrl, isNull);
  });

  test(
    'returns an unreadable version as is for the caller to reject',
    () async {
      when(() => reader.call()).thenAnswer(
        (_) async => {
          'isRequiredToUpdate': true,
          'requiredVersion': 'abc',
          'latestVersion': 'def',
        },
      );

      final policy =
          (await service.getVersionPolicy() as Success<AppVersionPolicyModel>)
              .data;
      expect(policy.requiredVersion, 'abc');
      expect(policy.latestVersion, 'def');
    },
  );

  test('returns a failure when the read fails', () async {
    when(() => reader.call()).thenThrow(StateError('indisponible'));

    final result = await service.getVersionPolicy();

    expect(result, isA<Failed<AppVersionPolicyModel>>());
  });
}
