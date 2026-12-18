import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/feature/feature_update/data/local_service/feature_update_seen_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('an unknown announcement id is not seen', () async {
    final storage = FeatureUpdateSeenStorage();

    expect(await storage.isSeen('feature-1'), isFalse);
  });

  test('a marked announcement id is seen', () async {
    final storage = FeatureUpdateSeenStorage();
    await storage.markSeen('feature-1');

    expect(await storage.isSeen('feature-1'), isTrue);
    expect(await storage.isSeen('feature-2'), isFalse);
  });

  test('marked ids persist across storage instances', () async {
    await FeatureUpdateSeenStorage().markSeen('feature-1');

    final storage = FeatureUpdateSeenStorage();

    expect(await storage.isSeen('feature-1'), isTrue);
  });

  test('markSeen is idempotent', () async {
    final storage = FeatureUpdateSeenStorage();
    await storage.markSeen('feature-1');
    await storage.markSeen('feature-1');

    final preferences = await SharedPreferences.getInstance();
    expect(preferences.getStringList(FeatureUpdateSeenStorage.seenIdsKey), [
      'feature-1',
    ]);
  });

  test('an injected preferences backend is used', () async {
    SharedPreferences.setMockInitialValues({
      FeatureUpdateSeenStorage.seenIdsKey: ['feature-1'],
    });
    final preferences = await SharedPreferences.getInstance();
    final storage = FeatureUpdateSeenStorage(preferences: preferences);

    expect(await storage.isSeen('feature-1'), isTrue);
  });
}
