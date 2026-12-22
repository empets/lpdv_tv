import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/contents/domaine/repository/contents_repository.dart';
import 'package:lpdv_tv/feature/contents/domaine/usecase/get_contents_usecase.dart';
import 'package:lpdv_tv/feature/favorites/presentation/bloc/content_favorite_bloc.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
import 'package:lpdv_tv/feature/home/domaine/usecase/get_categorie_content_by_idorslug_usecase.dart';
import 'package:lpdv_tv/feature/home/presentation/page/content_detail_screen.dart';
import 'package:lpdv_tv/feature/intervenants/domaine/repository/intervenants_repository.dart';
import 'package:lpdv_tv/feature/intervenants/domaine/usecase/get_intervenant_usecase.dart';
import 'package:lpdv_tv/feature/intervenants/presentation/bloc/intervenant_contents_bloc.dart';
import 'package:lpdv_tv/feature/intervenants/presentation/bloc/intervenant_detail_bloc.dart';
import 'package:lpdv_tv/feature/intervenants/presentation/page/intervenant_detail_screen.dart';
import 'package:mocktail/mocktail.dart';

class _MockIntervenantsRepository extends Mock
    implements IntervenantsRepository {}

class _MockContentsRepository extends Mock implements ContentsRepository {}

class _MockGetContentByIdUsecase extends Mock
    implements GetCategoriesContentsByIdSlugUsecase {}

class _MockContentFavoriteBloc
    extends MockBloc<ContentFavoriteEvent, ContentFavoriteState>
    implements ContentFavoriteBloc {}

Intervenant _intervenant({
  String id = 'interv-1',
  String slug = 'abraham-gadji',
  String name = 'ABRAHAM GADJI',
  String? title = 'Pasteur',
  List<String>? roles = const ['orateur'],
  String? bio,
  String? photoUrl,
  String? coverUrl,
  String? email,
  String? phone,
  String? website,
  int contentsCount = 3,
  IntervenantChurch? church,
  IntervenantSocials? socials,
}) => Intervenant(
  id: id,
  slug: slug,
  name: name,
  title: title,
  roles: roles,
  bio: bio,
  photoUrl: photoUrl,
  coverUrl: coverUrl,
  email: email,
  phone: phone,
  website: website,
  contentsCount: contentsCount,
  church: church,
  socials: socials,
);

Content _content({String id = 'content-1'}) => Content(
  id: id,
  title: 'LE CHRÉTIEN FACE À LA POLITIQUE',
  slug: 'le-chretien-face-a-la-politique',
  type: 'video',
);

PageContent _page(List<Content> contents) => PageContent(
  data: contents,
  meta: PageMeta(
    total: contents.length,
    page: 1,
    perPage: 12,
    lastPage: 1,
  ),
);

void main() {
  late _MockIntervenantsRepository intervenantsRepository;
  late _MockContentsRepository contentsRepository;
  late _MockGetContentByIdUsecase getContentByIdUsecase;
  late _MockContentFavoriteBloc favoriteBloc;

  setUp(() async {
    await getIt.reset();
    intervenantsRepository = _MockIntervenantsRepository();
    contentsRepository = _MockContentsRepository();
    getContentByIdUsecase = _MockGetContentByIdUsecase();
    favoriteBloc = _MockContentFavoriteBloc();
    when(() => favoriteBloc.state).thenReturn(const ContentFavoriteState());
    whenListen(
      favoriteBloc,
      const Stream<ContentFavoriteState>.empty(),
      initialState: const ContentFavoriteState(),
    );
    getIt.registerFactory<ContentFavoriteBloc>(() => favoriteBloc);
    getIt.registerFactory<IntervenantDetailBloc>(
      () => IntervenantDetailBloc(
        getIntervenantUsecase: GetIntervenantUsecase(intervenantsRepository),
      ),
    );
    getIt.registerFactory<IntervenantContentsBloc>(
      () => IntervenantContentsBloc(
        getContentsUsecase: GetContentsUsecase(contentsRepository),
      ),
    );
    getIt.registerFactory<GetCategoriesContentsByIdSlugUsecase>(
      () => getContentByIdUsecase,
    );
  });

  tearDown(() async => getIt.reset());

  void stubDetail(String idOrSlug, Either<Failure, Intervenant> result) {
    when(
      () => intervenantsRepository.getIntervenant(idOrSlug, lang: 'fr'),
    ).thenAnswer((_) async => result);
  }

  void stubContents(String intervenantId, Either<Failure, PageContent> result) {
    when(
      () => contentsRepository.getContents(
        type: null,
        sort: null,
        search: null,
        intervenantId: intervenantId,
        page: 1,
        perPage: 12,
        lang: 'fr',
      ),
    ).thenAnswer((_) async => result);
  }

  void setPhoneSize(WidgetTester tester) {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  Widget app(Intervenant intervenant) => ScreenUtilInit(
    designSize: const Size(390, 844),
    builder: (_, _) => MaterialApp(
      home: IntervenantDetailScreen(intervenant: intervenant),
    ),
  );

  testWidgets('shows a loading indicator while the detail is loading', (
    tester,
  ) async {
    setPhoneSize(tester);
    final completer = Completer<Either<Failure, Intervenant>>();
    when(
      () => intervenantsRepository.getIntervenant(
        'abraham-gadji',
        lang: 'fr',
      ),
    ).thenAnswer((_) => completer.future);
    stubContents('interv-1', Right(_page(const [])));

    await tester.pumpWidget(app(_intervenant()));
    await tester.pump();

    expect(find.byType(LinearProgressIndicator), findsOneWidget);

    completer.complete(Right(_intervenant()));
    await tester.pumpAndSettle();
  });

  testWidgets(
    'renders details, church, socials, bio and contents',
    (tester) async {
      setPhoneSize(tester);
      final detail = _intervenant(
        bio: 'Gadji Abraham est pasteur et professeur des universités.',
        email: 'contact@example.com',
        website: 'example.com',
        church: IntervenantChurch(
          id: 'church-1',
          slug: 'eben-ezer',
          name: 'Centre Évangélique Eben-Ezer',
          address: 'ABIDJAN RIVIERA FAYA',
          city: 'Abidjan',
          country: "Côte d'Ivoire",
        ),
        socials: IntervenantSocials(
          facebook: 'https://facebook.com/abraham',
          youtube: 'https://youtube.com/@abraham',
        ),
      );
      stubDetail('abraham-gadji', Right(detail));
      stubContents('interv-1', Right(_page([_content()])));

      await tester.pumpWidget(app(detail));
      await tester.pumpAndSettle();

      expect(find.text('ABRAHAM GADJI'), findsOneWidget);
      expect(find.text('PASTEUR'), findsOneWidget);
      expect(find.text('Orateur'), findsOneWidget);
      expect(find.text('3 enseignements'), findsOneWidget);
      expect(
        find.text('Gadji Abraham est pasteur et professeur des universités.'),
        findsOneWidget,
      );
      expect(find.text('Centre Évangélique Eben-Ezer'), findsOneWidget);
      expect(
        find.text("ABIDJAN RIVIERA FAYA, Abidjan, Côte d'Ivoire"),
        findsOneWidget,
      );
      expect(
        find.text('Facebook : https://facebook.com/abraham'),
        findsOneWidget,
      );
      expect(
        find.text('YouTube : https://youtube.com/@abraham'),
        findsOneWidget,
      );
      expect(find.text('Email : contact@example.com'), findsOneWidget);
      expect(find.text('CONTENUS'), findsOneWidget);
      expect(find.text('LE CHRÉTIEN FACE À LA POLITIQUE'), findsOneWidget);
    },
  );

  testWidgets('tapping a content opens the content detail screen', (
    tester,
  ) async {
    setPhoneSize(tester);
    final detail = _intervenant();
    final content = _content();
    stubDetail('abraham-gadji', Right(detail));
    stubContents('interv-1', Right(_page([content])));
    when(() => getContentByIdUsecase(any())).thenAnswer(
      (_) async => Right(content),
    );

    await tester.pumpWidget(app(detail));
    await tester.pumpAndSettle();

    final titleFinder = find.text('LE CHRÉTIEN FACE À LA POLITIQUE');
    await tester.ensureVisible(titleFinder);
    await tester.pumpAndSettle();
    await tester.tap(titleFinder);
    await tester.pump();
    await tester.pumpAndSettle();

    expect(find.byType(ContentDetailScreen), findsOneWidget);
  });

  testWidgets('hides the contents section when the intervenant has none', (
    tester,
  ) async {
    setPhoneSize(tester);
    final detail = _intervenant(contentsCount: 0);
    stubDetail('abraham-gadji', Right(detail));
    stubContents('interv-1', Right(_page(const [])));

    await tester.pumpWidget(app(detail));
    await tester.pumpAndSettle();

    expect(find.text('CONTENUS'), findsNothing);
  });

  testWidgets('shows an explicit error with a way back', (tester) async {
    setPhoneSize(tester);
    stubDetail(
      'abraham-gadji',
      const Left(NotFoundFailure(message: 'Intervenant introuvable.')),
    );
    stubContents('interv-1', Right(_page(const [])));

    await tester.pumpWidget(app(_intervenant()));
    await tester.pumpAndSettle();

    expect(find.text('Intervenant introuvable.'), findsOneWidget);
    expect(find.text('Retour'), findsOneWidget);
  });
}
