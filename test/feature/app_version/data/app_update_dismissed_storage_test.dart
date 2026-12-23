import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/feature/app_version/data/local_service/app_update_dismissed_storage.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockSharedPreferences extends Mock implements SharedPreferences {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('returns null when no version has been dismissed', () async {
    final storage = AppUpdateDismissedStorage();
    expect(await storage.getDismissedVersion(), isNull);
  });

  test('persists the dismissed version between instances', () async {
    final storage = AppUpdateDismissedStorage();
    await storage.markDismissed(' 1.4.0 ');

    expect(await storage.getDismissedVersion(), '1.4.0');
    final restored = AppUpdateDismissedStorage();
    expect(await restored.getDismissedVersion(), '1.4.0');
  });

  test('fails open when preferences throw', () async {
    final preferences = _MockSharedPreferences();
    when(() => preferences.getString(any())).thenThrow(Exception('broken'));
    when(
      () => preferences.setString(any(), any()),
    ).thenThrow(Exception('full'));

    final storage = AppUpdateDismissedStorage(preferences: preferences);
    expect(await storage.getDismissedVersion(), isNull);
    await expectLater(storage.markDismissed('1.4.0'), completes);
  });
}
