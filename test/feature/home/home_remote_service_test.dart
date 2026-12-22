import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:lpdv_tv/config/env.dart';
import 'package:lpdv_tv/core/model/api/api_result.dart';
import 'package:lpdv_tv/feature/home/data/models/content_model.dart';
import 'package:lpdv_tv/feature/home/data/remote_service/home_remote_service_impl.dart';
import 'package:lpdv_tv/feature/home/data/repository/home_repository_impl.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';

void main() {
  setUpAll(() => AppConfig.setup(Environment.development));

  const base = 'http://localhost:3011/api/v1';

  Map<String, dynamic> slideJson({
    required String id,
    required String title,
    String? imageUrl,
    String? videoUrl,
    String? cta1Label,
    String? cta1Link,
    String? cta2Label,
    String? cta2Link,
    int? durationSeconds,
    required int order,
    required bool isActive,
  }) => {
    'id': id,
    'title': title,
    'description': null,
    'imageUrl': imageUrl,
    'videoUrl': videoUrl,
    'cta1Label': cta1Label,
    'cta1Link': cta1Link,
    'cta2Label': cta2Label,
    'cta2Link': cta2Link,
    'durationSeconds': durationSeconds,
    'translations': {
      'cta1Label': 'Discover our shows',
      'cta2Label': 'Browse our library',
    },
    'order': order,
    'isActive': isActive,
  };

  test('GET /slides sends lang fr and parses the real slide keys', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return http.Response(
        jsonEncode([
          slideJson(
            id: 'slide-1',
            title: 'Le canal de vie',
            imageUrl: 'https://media.example/image.jpg',
            videoUrl: 'https://media.example/video.mp4',
            cta1Label: 'Découvrir nos émissions',
            cta1Link: 'https://laparoledevie.tv/shows',
            cta2Label: 'Parcourir notre bibliothèque',
            cta2Link: 'https://laparoledevie.tv/library',
            durationSeconds: 7,
            order: 1,
            isActive: true,
          ),
        ]),
        200,
      );
    });
    final service = HomeRemoteServiceImpl(client);

    final result = await service.getSlides();

    expect(requests.single.method, 'GET');
    expect(requests.single.url.toString(), '$base/slides?lang=fr');
    expect(result, isA<Success<List<HomeHeroSlideModel>>>());
    final model = (result as Success<List<HomeHeroSlideModel>>).data.single;
    expect(model.image, 'https://media.example/image.jpg');
    expect(model.video, 'https://media.example/video.mp4');
    expect(model.cta1, 'Découvrir nos émissions');
    expect(model.cta2, 'Parcourir notre bibliothèque');
    expect(model.ctaLink1, 'https://laparoledevie.tv/shows');
    expect(model.ctaLink2, 'https://laparoledevie.tv/library');
    expect(model.durationSeconds, 7);
    expect(model.order, 1);
    expect(model.isActive, isTrue);
  });

  test('GET /emissions sends lang fr and parses emissions', () async {
    final requests = <http.Request>[];
    final client = MockClient((request) async {
      requests.add(request);
      return http.Response(
        jsonEncode([
          {
            'id': 'emission-1',
            'slug': 'emission-test',
            'title': 'Émission test',
            'description': 'Description émission',
            'format': 'video',
            'coverUrl': null,
            'host': null,
            'contentsCount': 2,
            'episodesCount': 1,
            'isActive': true,
            'category': null,
          },
        ]),
        200,
      );
    });
    final service = HomeRemoteServiceImpl(client);

    final result = await service.getEmissions();

    expect(requests.single.method, 'GET');
    expect(requests.single.url.toString(), '$base/emissions?lang=fr');
    expect(result, isA<Success<List<EmissionModel>>>());
    final emission = (result as Success<List<EmissionModel>>).data.single;
    expect(emission.title, 'Émission test');
    expect(emission.contentsCount, 2);
    expect(emission.episodesCount, 1);
  });

  test('repository keeps active slides sorted by order', () async {
    final client = MockClient((request) async {
      return http.Response(
        jsonEncode([
          slideJson(id: 's2', title: 'Deuxième', order: 2, isActive: true),
          slideJson(id: 's1', title: 'Inactive', order: 0, isActive: false),
          slideJson(id: 's3', title: 'Troisième', order: 3, isActive: true),
        ]),
        200,
      );
    });
    final repository = HomeRepositoryImpl(HomeRemoteServiceImpl(client));

    final result = await repository.getSlides();

    expect(result.isRight(), isTrue);
    final slides = result.fold(
      (_) => <HomeHeroSlide>[],
      (value) => value,
    );
    expect(slides.map((slide) => slide.id).toList(), ['s2', 's3']);
    expect(slides.map((slide) => slide.order).toList(), [2, 3]);
  });
}
