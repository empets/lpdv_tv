import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
import 'package:lpdv_tv/feature/intervenants/presentation/bloc/home_intervenants_bloc.dart';
import 'package:lpdv_tv/feature/intervenants/presentation/bloc/intervenant_contents_bloc.dart';
import 'package:lpdv_tv/feature/intervenants/presentation/bloc/intervenant_detail_bloc.dart';
import 'package:lpdv_tv/feature/intervenants/presentation/page/intervenant_detail_screen.dart';
import 'package:lpdv_tv/feature/intervenants/presentation/widget/intervenant_card.dart';
import 'package:lpdv_tv/feature/intervenants/presentation/widget/intervenants_section.dart';
import 'package:mocktail/mocktail.dart';

class _MockHomeIntervenantsBloc
    extends MockBloc<HomeIntervenantsEvent, ApiState<List<Intervenant>>>
    implements HomeIntervenantsBloc {}

class _MockIntervenantDetailBloc
    extends MockBloc<IntervenantDetailEvent, ApiState<Intervenant>>
    implements IntervenantDetailBloc {}

class _MockIntervenantContentsBloc
    extends MockBloc<IntervenantContentsEvent, ApiState<List<Content>>>
    implements IntervenantContentsBloc {}

Intervenant _intervenant({
  String id = 'interv-1',
  String name = 'ABRAHAM GADJI',
  String slug = 'abraham-gadji',
  String? title = 'Pasteur',
  List<String>? roles = const ['orateur'],
  int contentsCount = 3,
}) => Intervenant(
  id: id,
  slug: slug,
  name: name,
  title: title,
  roles: roles,
  contentsCount: contentsCount,
);

void main() {
  late _MockHomeIntervenantsBloc homeBloc;
  late _MockIntervenantDetailBloc detailBloc;
  late _MockIntervenantContentsBloc contentsBloc;

  setUp(() async {
    await getIt.reset();
    homeBloc = _MockHomeIntervenantsBloc();
    detailBloc = _MockIntervenantDetailBloc();
    contentsBloc = _MockIntervenantContentsBloc();
    getIt.registerFactory<HomeIntervenantsBloc>(() => homeBloc);
    getIt.registerFactory<IntervenantDetailBloc>(() => detailBloc);
    getIt.registerFactory<IntervenantContentsBloc>(() => contentsBloc);
    stubDetail(detailBloc, _intervenant());
    stubContents(contentsBloc, const ApiState<List<Content>>.success([]));
  });

  tearDown(() async => getIt.reset());

  void stubHome(ApiState<List<Intervenant>> state) {
    when(() => homeBloc.state).thenReturn(state);
    whenListen(
      homeBloc,
      const Stream<ApiState<List<Intervenant>>>.empty(),
      initialState: state,
    );
  }

  Widget app() => ScreenUtilInit(
    designSize: const Size(390, 844),
    builder: (_, _) => MaterialApp(
      home: BlocProvider<HomeIntervenantsBloc>.value(
        value: homeBloc,
        child: const Scaffold(
          body: Padding(
            padding: EdgeInsets.only(left: 16),
            child: IntervenantsSection(),
          ),
        ),
      ),
    ),
  );

  void setPhoneSize(WidgetTester tester) {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  testWidgets('shows a skeleton while intervenants are loading', (
    tester,
  ) async {
    setPhoneSize(tester);
    stubHome(const ApiState<List<Intervenant>>.load());

    await tester.pumpWidget(app());
    await tester.pump();

    expect(find.byKey(const ValueKey('intervenants_skeleton')), findsOneWidget);
    expect(find.byType(IntervenantCard), findsNothing);
  });

  testWidgets('hides the section when the list is empty or failed', (
    tester,
  ) async {
    setPhoneSize(tester);
    stubHome(const ApiState<List<Intervenant>>.success([]));
    await tester.pumpWidget(app());
    await tester.pump();
    expect(find.byType(IntervenantCard), findsNothing);
    expect(find.byKey(const ValueKey('intervenants_skeleton')), findsNothing);

    stubHome(const ApiState<List<Intervenant>>.failed('Erreur réseau'));
    await tester.pumpWidget(app());
    await tester.pump();
    expect(find.byType(IntervenantCard), findsNothing);
  });

  testWidgets('renders cards and opens the detail screen on tap', (
    tester,
  ) async {
    setPhoneSize(tester);
    stubHome(
      ApiState.success([
        _intervenant(),
        _intervenant(
          id: 'interv-2',
          slug: 'edmond-ahin',
          name: 'EDMOND AHIN',
          title: 'Pasteur',
          contentsCount: 1,
        ),
      ]),
    );

    await tester.pumpWidget(app());
    await tester.pump();

    expect(find.text('ABRAHAM GADJI'), findsOneWidget);
    expect(find.text('EDMOND AHIN'), findsOneWidget);
    expect(find.text('Pasteur · Orateur'), findsNWidgets(2));
    expect(find.text('3 enseignements'), findsOneWidget);
    expect(find.text('1 enseignement'), findsOneWidget);

    await tester.tap(find.text('ABRAHAM GADJI'));
    await tester.pump();
    await tester.pumpAndSettle();

    expect(find.byType(IntervenantDetailScreen), findsOneWidget);
    expect(find.text('ABRAHAM GADJI'), findsWidgets);
  });
}

void stubDetail(
  _MockIntervenantDetailBloc bloc,
  Intervenant intervenant,
) {
  final state = ApiState<Intervenant>.success(intervenant);
  when(() => bloc.state).thenReturn(state);
  whenListen(
    bloc,
    const Stream<ApiState<Intervenant>>.empty(),
    initialState: state,
  );
}

void stubContents(
  _MockIntervenantContentsBloc bloc,
  ApiState<List<Content>> state,
) {
  when(() => bloc.state).thenReturn(state);
  whenListen(
    bloc,
    const Stream<ApiState<List<Content>>>.empty(),
    initialState: state,
  );
}
