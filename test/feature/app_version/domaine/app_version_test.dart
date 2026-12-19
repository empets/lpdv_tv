import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/feature/app_version/domaine/entities/app_version.dart';

void main() {
  AppVersion parse(String value) => AppVersion.parse(value);

  group('AppVersion.parse', () {
    test('accepts major.minor.patch', () {
      expect(parse('1.2.0').toString(), '1.2.0');
    });

    test('tolerates a leading v and surrounding spaces', () {
      expect(parse(' v1.2.0 ').toString(), '1.2.0');
    });

    test('rejects invalid values', () {
      for (final value in [
        '',
        '1',
        '1.2',
        '1.2.3.4',
        '1.2.x',
        '1..3',
        'abc',
        'v',
      ]) {
        expect(
          () => AppVersion.parse(value),
          throwsA(isA<FormatException>()),
          reason: value,
        );
        expect(AppVersion.tryParse(value), isNull, reason: value);
      }
    });

    test('tryParse returns null for null', () {
      expect(AppVersion.tryParse(null), isNull);
    });
  });

  group('AppVersion comparison', () {
    test('a lower installed version is outdated', () {
      expect(parse('1.2.0') < parse('1.3.0'), isTrue);
    });

    test('an equal version is up to date', () {
      expect(parse('1.3.0') >= parse('1.3.0'), isTrue);
      expect(parse('1.3.0'), parse('1.3.0'));
    });

    test('a higher installed version is up to date', () {
      expect(parse('1.4.2') >= parse('1.3.0'), isTrue);
    });

    test('segments are compared numerically', () {
      expect(parse('1.10.0') >= parse('1.9.0'), isTrue);
      expect(parse('2.0.0') >= parse('1.99.99'), isTrue);
      expect(parse('1.0.10') >= parse('1.0.9'), isTrue);
    });

    test('sorts versions from oldest to newest', () {
      final sorted = [parse('1.10.0'), parse('1.2.0'), parse('1.9.0')]..sort();

      expect(sorted.map((v) => v.toString()), ['1.2.0', '1.9.0', '1.10.0']);
    });
  });
}
