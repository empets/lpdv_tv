import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/core/model/error/failure.dart';
import 'package:lpdv_tv/feature/contents/domaine/repository/contents_repository.dart';
import 'package:lpdv_tv/feature/contents/domaine/usecase/get_contents_usecase.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
import 'package:lpdv_tv/feature/intervenants/domaine/repository/intervenants_repository.dart';
import 'package:lpdv_tv/feature/intervenants/domaine/usecase/get_intervenant_usecase.dart';
import 'package:lpdv_tv/feature/intervenants/domaine/usecase/get_intervenants_usecase.dart';
import 'package:lpdv_tv/feature/intervenants/presentation/bloc/home_intervenants_bloc.dart';
import 'package:lpdv_tv/feature/intervenants/presentation/bloc/intervenant_contents_bloc.dart';
import 'package:lpdv_tv/feature/intervenants/presentation/bloc/intervenant_detail_bloc.dart';
import 'package:mocktail/mocktail.dart';

class _MockIntervenantsRepository extends Mock
    implements IntervenantsRepository {}

class _MockContentsRepository extends Mock implements ContentsRepository {}

Intervenant _intervenant({
  String id = 'interv-1',
  String slug = 'abraham-gadji',
  String name = 'ABRAHAM GADJI',
  String? title = 'Pasteur',
  List<String>? roles = const ['orateur'],
  int contentsCount = 3,
  IntervenantChurch? church,
}) => Intervenant(
  id: id,
  slug: slug,
  name: name,
  title: title,
  roles: roles,
  contentsCount: contentsCount,
  church: church,
);

void main() {
  late _MockIntervenantsRepository intervenantsRepository;
  late _MockContentsRepository contentsRepository;

  setUp(() {
    intervenantsRepository = _MockIntervenantsRepository();
    contentsRepository = _MockContentsRepository();
  });

  blocTest<HomeIntervenantsBloc, ApiState<List<Intervenant>>>(
    'loads the intervenants for the home section',
    build: () {
      when(
        () => intervenantsRepository.getIntervenants(role: null, lang: 'fr'),
      ).thenAnswer((_) async => Right([_intervenant()]));
      return HomeIntervenantsBloc(
        getIntervenantsUsecase: GetIntervenantsUsecase(intervenantsRepository),
      );
    },
    act: (bloc) => bloc.add(const FetchIntervenantsEvent()),
    expect: () => [
      isA<LoadState<List<Intervenant>>>(),
      isA<SuccessState<List<Intervenant>>>().having(
        (state) => state.data.single.name,
        'name',
        'ABRAHAM GADJI',
      ),
    ],
    verify: (_) {
      verify(
        () => intervenantsRepository.getIntervenants(role: null, lang: 'fr'),
      ).called(1);
    },
  );

  blocTest<HomeIntervenantsBloc, ApiState<List<Intervenant>>>(
    'accepts an empty list',
    build: () {
      when(
        () => intervenantsRepository.getIntervenants(role: null, lang: 'fr'),
      ).thenAnswer((_) async => const Right(<Intervenant>[]));
      return HomeIntervenantsBloc(
        getIntervenantsUsecase: GetIntervenantsUsecase(intervenantsRepository),
      );
    },
    act: (bloc) => bloc.add(const FetchIntervenantsEvent()),
    expect: () => [
      isA<LoadState<List<Intervenant>>>(),
      isA<SuccessState<List<Intervenant>>>().having(
        (state) => state.data,
        'data',
        isEmpty,
      ),
    ],
  );

  blocTest<HomeIntervenantsBloc, ApiState<List<Intervenant>>>(
    'reports a load failure',
    build: () {
      when(
        () => intervenantsRepository.getIntervenants(role: null, lang: 'fr'),
      ).thenAnswer(
        (_) async => const Left(NetworkFailure(message: 'Réseau indisponible')),
      );
      return HomeIntervenantsBloc(
        getIntervenantsUsecase: GetIntervenantsUsecase(intervenantsRepository),
      );
    },
    act: (bloc) => bloc.add(const FetchIntervenantsEvent()),
    expect: () => [
      isA<LoadState<List<Intervenant>>>(),
      isA<FailedState<List<Intervenant>>>().having(
        (state) => state.message,
        'message',
        'Réseau indisponible',
      ),
    ],
  );

  blocTest<IntervenantDetailBloc, ApiState<Intervenant>>(
    'loads the intervenant detail with its church',
    build: () {
      when(
        () => intervenantsRepository.getIntervenant(
          'abraham-gadji',
          lang: 'fr',
        ),
      ).thenAnswer(
        (_) async => Right(
          _intervenant(
            church: IntervenantChurch(
              id: 'church-1',
              slug: 'eben-ezer',
              name: 'Centre Évangélique Eben-Ezer',
              city: 'Abidjan',
            ),
          ),
        ),
      );
      return IntervenantDetailBloc(
        getIntervenantUsecase: GetIntervenantUsecase(intervenantsRepository),
      );
    },
    act: (bloc) =>
        bloc.add(const FetchIntervenantDetailEvent('abraham-gadji')),
    expect: () => [
      isA<LoadState<Intervenant>>(),
      isA<SuccessState<Intervenant>>()
          .having((state) => state.data.name, 'name', 'ABRAHAM GADJI')
          .having(
            (state) => state.data.church?.name,
            'church',
            'Centre Évangélique Eben-Ezer',
          ),
    ],
  );

  blocTest<IntervenantDetailBloc, ApiState<Intervenant>>(
    'reports a detail failure',
    build: () {
      when(
        () => intervenantsRepository.getIntervenant('unknown', lang: 'fr'),
      ).thenAnswer(
        (_) async => const Left(NotFoundFailure(message: 'Introuvable')),
      );
      return IntervenantDetailBloc(
        getIntervenantUsecase: GetIntervenantUsecase(intervenantsRepository),
      );
    },
    act: (bloc) => bloc.add(const FetchIntervenantDetailEvent('unknown')),
    expect: () => [
      isA<LoadState<Intervenant>>(),
      isA<FailedState<Intervenant>>().having(
        (state) => state.message,
        'message',
        'Introuvable',
      ),
    ],
  );

  blocTest<IntervenantContentsBloc, ApiState<List<Content>>>(
    'loads the contents of an intervenant',
    build: () {
      when(
        () => contentsRepository.getContents(
          type: null,
          sort: null,
          search: null,
          intervenantId: 'interv-1',
          page: 1,
          perPage: 12,
          lang: 'fr',
        ),
      ).thenAnswer(
        (_) async => Right(
          PageContent(
            data: [
              Content(
                id: 'content-1',
                title: 'LE CHRÉTIEN FACE À LA POLITIQUE',
                slug: 'le-chretien-face-a-la-politique',
                type: 'video',
              ),
            ],
            meta: PageMeta(total: 1, page: 1, perPage: 12, lastPage: 1),
          ),
        ),
      );
      return IntervenantContentsBloc(
        getContentsUsecase: GetContentsUsecase(contentsRepository),
      );
    },
    act: (bloc) => bloc.add(const FetchIntervenantContentsEvent('interv-1')),
    expect: () => [
      isA<LoadState<List<Content>>>(),
      isA<SuccessState<List<Content>>>().having(
        (state) => state.data.single.title,
        'title',
        'LE CHRÉTIEN FACE À LA POLITIQUE',
      ),
    ],
  );

  blocTest<IntervenantContentsBloc, ApiState<List<Content>>>(
    'reports a contents failure',
    build: () {
      when(
        () => contentsRepository.getContents(
          type: null,
          sort: null,
          search: null,
          intervenantId: 'interv-1',
          page: 1,
          perPage: 12,
          lang: 'fr',
        ),
      ).thenAnswer(
        (_) async => const Left(NetworkFailure(message: 'Erreur contenus')),
      );
      return IntervenantContentsBloc(
        getContentsUsecase: GetContentsUsecase(contentsRepository),
      );
    },
    act: (bloc) => bloc.add(const FetchIntervenantContentsEvent('interv-1')),
    expect: () => [
      isA<LoadState<List<Content>>>(),
      isA<FailedState<List<Content>>>().having(
        (state) => state.message,
        'message',
        'Erreur contenus',
      ),
    ],
  );
}
