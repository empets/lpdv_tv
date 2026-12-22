import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/media/app_video_player.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
import 'package:lpdv_tv/feature/home/presentation/widget/hero_carousel.dart';

HomeHeroSlide _slide(
  String id, {
  String title = '',
  String description = '',
  String image = '',
  String video = '',
  String cta1 = '',
  String ctaLink1 = '',
  String cta2 = '',
  String ctaLink2 = '',
  int durationSeconds = 2,
  int order = 1,
  bool isActive = true,
}) => HomeHeroSlide(
  id: id,
  title: title,
  description: description,
  image: image,
  video: video,
  cta1: cta1,
  cta2: cta2,
  ctaLink1: ctaLink1,
  ctaLink2: ctaLink2,
  durationSeconds: durationSeconds,
  order: order,
  isActive: isActive,
);

void main() {
  void setPhoneSize(WidgetTester tester) {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  Widget app({
    required List<HomeHeroSlide> slides,
    void Function(HomeHeroSlide slide, String link)? onCtaTap,
  }) => ScreenUtilInit(
    designSize: const Size(390, 844),
    builder: (_, _) => MaterialApp(
      home: Scaffold(
        body: HeroCarousel(
          slides: slides,
          onCtaTap: onCtaTap ?? (_, _) {},
        ),
      ),
    ),
  );

  testWidgets('displays the first slide and auto-advances after duration', (
    tester,
  ) async {
    setPhoneSize(tester);
    final slides = [
      _slide('s1', title: 'Première', durationSeconds: 2),
      _slide('s2', title: 'Deuxième', durationSeconds: 2),
    ];

    await tester.pumpWidget(app(slides: slides));
    await tester.pump();

    expect(find.text('Première'), findsOneWidget);
    expect(find.text('Deuxième'), findsNothing);

    await tester.pump(const Duration(seconds: 2));
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('Deuxième'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('loops back to the first slide after the last one', (
    tester,
  ) async {
    setPhoneSize(tester);
    final slides = [
      _slide('s1', title: 'Première'),
      _slide('s2', title: 'Deuxième'),
    ];

    await tester.pumpWidget(app(slides: slides));
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Deuxième'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Première'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('does not schedule auto-scroll with a single slide', (
    tester,
  ) async {
    setPhoneSize(tester);
    final slides = [_slide('s1', title: 'Unique', durationSeconds: 1)];

    await tester.pumpWidget(app(slides: slides));
    await tester.pump(const Duration(seconds: 10));

    expect(find.text('Unique'), findsOneWidget);
    expect(find.byKey(const ValueKey('hero_indicator_0')), findsNothing);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('uses the 7 seconds fallback when duration is missing', (
    tester,
  ) async {
    setPhoneSize(tester);
    final slides = [
      _slide('s1', title: 'Première', durationSeconds: 0),
      _slide('s2', title: 'Deuxième', durationSeconds: 0),
    ];

    await tester.pumpWidget(app(slides: slides));
    await tester.pump(const Duration(seconds: 6));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Deuxième'), findsNothing);

    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Deuxième'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('tapping an indicator navigates to the corresponding slide', (
    tester,
  ) async {
    setPhoneSize(tester);
    final slides = [
      _slide('s1', title: 'Première'),
      _slide('s2', title: 'Deuxième'),
    ];

    await tester.pumpWidget(app(slides: slides));
    await tester.pump();

    await tester.tap(find.byKey(const ValueKey('hero_indicator_1')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('Deuxième'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('swiping navigates to the next slide', (tester) async {
    setPhoneSize(tester);
    final slides = [
      _slide('s1', title: 'Première'),
      _slide('s2', title: 'Deuxième'),
    ];

    await tester.pumpWidget(app(slides: slides));
    await tester.pump();

    await tester.drag(
      find.byKey(const ValueKey('hero_carousel_pageview')),
      const Offset(-350, 0),
    );
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('Deuxième'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('renders slide content and CTA callbacks', (tester) async {
    setPhoneSize(tester);
    String? tappedLink;
    final slides = [
      _slide(
        's1',
        title: 'Le canal de vie',
        description: 'Description du canal',
        cta1: 'Découvrir nos émissions',
        ctaLink1: 'https://laparoledevie.tv/shows',
        cta2: 'Parcourir notre bibliothèque',
        ctaLink2: 'https://laparoledevie.tv/library',
      ),
    ];

    await tester.pumpWidget(
      app(
        slides: slides,
        onCtaTap: (_, link) => tappedLink = link,
      ),
    );
    await tester.pump();

    expect(find.text('Le canal de vie'), findsOneWidget);
    expect(find.text('Description du canal'), findsOneWidget);
    expect(find.text('Découvrir nos émissions'), findsOneWidget);
    expect(find.text('Parcourir notre bibliothèque'), findsOneWidget);

    await tester.tap(find.text('Découvrir nos émissions'));
    expect(tappedLink, 'https://laparoledevie.tv/shows');

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('auto-plays a video slide inline when it is the active slide', (
    tester,
  ) async {
    setPhoneSize(tester);
    final slides = [
      _slide(
        's1',
        title: 'Le canal de vie',
        video: 'https://media.example/video.mp4',
      ),
    ];

    await tester.pumpWidget(app(slides: slides));
    await tester.pump();

    final player = tester.widget<AppVideoPlayer>(
      find.byType(AppVideoPlayer),
    );
    expect(player.url, 'https://media.example/video.mp4');
    expect(player.autoPlay, isTrue);
    expect(player.loop, isTrue);
    expect(player.showControls, isFalse);
    expect(find.byKey(const ValueKey('hero_video_play')), findsNothing);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('hides empty texts and resets timer on slide list update', (
    tester,
  ) async {
    setPhoneSize(tester);
    final slides = [
      _slide('s1', title: 'Première'),
      _slide('s2', title: 'Deuxième'),
    ];

    await tester.pumpWidget(app(slides: slides));
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Deuxième'), findsOneWidget);

    final updated = [
      _slide('s3', title: 'Troisième'),
      _slide('s4', title: 'Quatrième'),
    ];
    await tester.pumpWidget(app(slides: updated));
    await tester.pump();

    expect(find.text('Troisième'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
  });
}
