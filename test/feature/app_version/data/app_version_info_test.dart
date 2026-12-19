import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/feature/app_version/data/app_version_info.dart';
import 'package:mocktail/mocktail.dart';
import 'package:package_info_plus/package_info_plus.dart';

class _MockClient extends Mock implements PackageInfoClient {}

PackageInfo _info(String version) => PackageInfo(
  appName: 'app',
  packageName: 'pkg',
  version: version,
  buildNumber: '1',
);

void main() {
  late _MockClient client;

  setUp(() => client = _MockClient());

  test('returns the installed version', () async {
    when(() => client.getAll()).thenAnswer((_) async => _info('1.4.2'));

    final version = await AppVersionInfo(client: client).installedVersion;

    expect(version.toString(), '1.4.2');
  });

  test('returns null when the version is unreadable', () async {
    when(() => client.getAll()).thenAnswer((_) async => _info('beta'));

    final version = await AppVersionInfo(client: client).installedVersion;

    expect(version, isNull);
  });

  test('returns null when the platform call fails', () async {
    when(() => client.getAll()).thenThrow(StateError('indisponible'));

    final version = await AppVersionInfo(client: client).installedVersion;

    expect(version, isNull);
  });
}
