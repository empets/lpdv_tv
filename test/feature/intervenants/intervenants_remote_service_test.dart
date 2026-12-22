import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:lpdv_tv/config/env.dart';
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/feature/home/data/models/content_model.dart';
import 'package:lpdv_tv/feature/intervenants/data/remote_service/intervenants_remote_service_impl.dart';

void main() {
  setUpAll(() => AppConfig.setup(Environment.development));

  const base = 'http://localhost:3011/api/v1';
  final intervenant = {
    'id': '6646b331-d261-4495-9772-3269f9b11c52',
    'slug': 'abraham-gadji',
    'name': 'ABRAHAM  GADJI',
    'title': 'Pasteur ',
    'roles': ['orateur'],
    'bio': 'Gadji Abraham est pasteur et professeur des universités.',
    'translations': null,
    'photoUrl': 'https://media.laparoledevie.tv/photo.jpg',
    'coverUrl': 'https://media.laparoledevie.tv/cover.jpg',
    'churchId': '0257329f-5e0a-46ee-91a5-d46a29d213c4',
    'email': null,
    'phone': null,
    'website': null,
    'socials': <String, dynamic>{},
    'contentsCount': 3,
  };
  final servants = [
    {
      'id': '69dc81a1-fbc3-49c5-89da-b1e0e67ec32d',
      'slug': 'aristide-franck-somian-bale',
      'name': 'ARISTIDE FRANCK SOMIAN BALE',
      'title': 'Prophète ',
      'roles': ['orateur'],
      'bio': null,
      'photoUrl': null,
      'coverUrl': null,
      'churchId': null,
      'email': null,
      'phone': null,
      'website': null,
      'socials': <String, dynamic>{},
      'contentsCount': 0,
    },
  ];

  test('GET /intervenants sends lang and parses the real array payload', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return http.Response(jsonEncode(servants), 200);
    });
    final service = IntervenantsRemoteServiceImpl(client);

    final result = await service.getIntervenants(lang: 'fr');

    expect(requests.single.method, 'GET');
    expect(requests.single.url.toString(), '$base/intervenants?lang=fr');
    expect(result, isA<Success<List<IntervenantModel>>>());
    final items = (result as Success<List<IntervenantModel>>).data;
    expect(items.single.name, 'ARISTIDE FRANCK SOMIAN BALE');
    expect(items.single.roles, ['orateur']);
    expect(items.single.contentsCount, 0);
  });

  test('GET /intervenants forwards an optional role filter', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return http.Response(jsonEncode(servants), 200);
    });
    final service = IntervenantsRemoteServiceImpl(client);

    await service.getIntervenants(role: 'animateur', lang: 'fr');

    expect(
      requests.single.url.toString(),
      '$base/intervenants?role=animateur&lang=fr',
    );
  });

  test('GET /intervenants/{idOrSlug} parses church and roles', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return http.Response(
        jsonEncode({
          ...intervenant,
          'socials': {
            'facebook': 'https://facebook.com/abraham',
            'youtube': 'https://youtube.com/@abraham',
          },
          'church': {
            'id': '0257329f-5e0a-46ee-91a5-d46a29d213c4',
            'slug': 'centre-evangelique-eben-ezer',
            'name': 'Centre Évangélique Eben-Ezer',
            'description': 'CENTRE EVANGELIQUE EBEN-EZER',
            'address': 'ABIDJAN RIVIERA FAYA',
            'city': 'Abidjan',
            'country': "Côte d'Ivoire",
            'pastorName': 'Pasteur GADJI ABRAHAM',
            'phone': null,
            'email': null,
            'website': null,
            'latitude': null,
            'longitude': null,
            'photoUrl': 'https://media.laparoledevie.tv/church.jpg',
          },
        }),
        200,
      );
    });
    final service = IntervenantsRemoteServiceImpl(client);

    final result = await service.getIntervenant('abraham-gadji', lang: 'fr');

    expect(
      requests.single.url.toString(),
      '$base/intervenants/abraham-gadji?lang=fr',
    );
    expect(result, isA<Success<IntervenantModel>>());
    final model = (result as Success<IntervenantModel>).data;
    expect(model.roles, ['orateur']);
    expect(model.church?.name, 'Centre Évangélique Eben-Ezer');
    expect(model.church?.city, 'Abidjan');
    expect(model.socials?.facebook, 'https://facebook.com/abraham');
    expect(model.socials?.youtube, 'https://youtube.com/@abraham');
  });
}
