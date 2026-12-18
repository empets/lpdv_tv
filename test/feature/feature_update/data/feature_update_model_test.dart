import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/feature/feature_update/data/models/feature_update_model.dart';
import 'package:lpdv_tv/feature/feature_update/domaine/entities/feature_update.dart';

void main() {
  test('fromJson parses a complete payload', () {
    final model = FeatureUpdateModel.fromJson({
      'id': 'feature-1',
      'title': 'Nouveau lecteur',
      'description': 'Une nouvelle expérience de lecture.',
      'isRequired': true,
    });

    expect(model.id, 'feature-1');
    expect(model.title, 'Nouveau lecteur');
    expect(model.description, 'Une nouvelle expérience de lecture.');
    expect(model.isRequired, isTrue);
  });

  test('fromJson rejects a payload without id', () {
    expect(
      () => FeatureUpdateModel.fromJson({'title': 'Nouveau lecteur'}),
      throwsA(isA<TypeError>()),
    );
  });

  test('fromJson rejects an invalid id type', () {
    expect(
      () => FeatureUpdateModel.fromJson({'id': 42}),
      throwsA(isA<TypeError>()),
    );
  });

  test('toDomain maps every field', () {
    final domain = FeatureUpdateModel.toDomain(
      FeatureUpdateModel.fromJson({
        'id': 'feature-1',
        'title': 'Nouveau lecteur',
        'description': 'Une nouvelle expérience de lecture.',
        'isRequired': true,
      }),
    );

    expect(
      domain,
      const FeatureUpdate(
        id: 'feature-1',
        title: 'Nouveau lecteur',
        description: 'Une nouvelle expérience de lecture.',
        isRequired: true,
      ),
    );
  });

  test('toDomain defaults missing optional fields', () {
    final domain = FeatureUpdateModel.toDomain(
      FeatureUpdateModel.fromJson({'id': 'feature-1'}),
    );

    expect(domain.title, isEmpty);
    expect(domain.description, isEmpty);
    expect(domain.isRequired, isFalse);
  });
}
