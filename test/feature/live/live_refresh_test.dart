import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/core/theme/app_theme.dart';
import 'package:lpdv_tv/feature/live/domaine/entities/live_catalog.dart';
import 'package:lpdv_tv/feature/live/live_screen.dart';
import 'package:lpdv_tv/feature/live/presentation/bloc/live_reminders_bloc.dart';
import 'package:lpdv_tv/feature/live/presentation/bloc/live_streams_bloc.dart';
import 'package:mocktail/mocktail.dart';

class _MockLiveStreamsBloc
    extends MockBloc<LiveStreamsEvent, ApiState<LiveCatalog>>
    implements LiveStreamsBloc {}

class _MockLiveRemindersBloc
    extends MockBloc<LiveRemindersEvent, ApiState<Set<String>>>
    implements LiveRemindersBloc {}

void main() {
  late _MockLiveStreamsBloc streamsBloc;
  late _MockLiveRemindersBloc remindersBloc;

  setUp(() async {
    await getIt.reset();
    streamsBloc = _MockLiveStreamsBloc();
    remindersBloc = _MockLiveRemindersBloc();

    whenListen(
      streamsBloc,
      const Stream<ApiState<LiveCatalog>>.empty(),
      initialState: const ApiState<LiveCatalog>.success(
        LiveCatalog(streams: []),
      ),
    );
    whenListen(
      remindersBloc,
      const Stream<ApiState<Set<String>>>.empty(),
      initialState: const ApiState<Set<String>>.success(<String>{}),
    );

    getIt.registerFactory<LiveStreamsBloc>(() => streamsBloc);
    getIt.registerFactory<LiveRemindersBloc>(() => remindersBloc);
  });

  tearDown(() async => getIt.reset());

  void setPhoneSize(WidgetTester tester) {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  Widget app(
    ValueNotifier<int> trigger, {
    bool isActive = true,
    ThemeData? theme,
  }) => ScreenUtilInit(
    designSize: const Size(390, 844),
    builder: (_, _) => MaterialApp(
      theme: theme,
      home: Scaffold(
        body: RefreshIndicator(
          onRefresh: () async {
            trigger.value++;
          },
          child: LiveSreen(isActive: isActive, refreshTrigger: trigger),
        ),
      ),
    ),
  );

  testWidgets('refresh reloads catalog and reminders when authenticated', (
    tester,
  ) async {
    setPhoneSize(tester);
    FlutterSecureStorage.setMockInitialValues({'accessToken': 'token'});
    final trigger = ValueNotifier<int>(0);
    addTearDown(trigger.dispose);

    await tester.pumpWidget(app(trigger));
    await tester.pump();
    await tester.pump();

    clearInteractions(streamsBloc);
    clearInteractions(remindersBloc);

    trigger.value++;
    await tester.pump();
    await tester.pump();

    verify(() => streamsBloc.add(const FetchLiveStreamsEvent())).called(1);
    verify(() => remindersBloc.add(const FetchLiveRemindersEvent())).called(1);
  });

  testWidgets('refresh skips reminders without an access token', (
    tester,
  ) async {
    setPhoneSize(tester);
    FlutterSecureStorage.setMockInitialValues({});
    final trigger = ValueNotifier<int>(0);
    addTearDown(trigger.dispose);

    await tester.pumpWidget(app(trigger));
    await tester.pump();
    await tester.pump();

    clearInteractions(streamsBloc);
    clearInteractions(remindersBloc);

    trigger.value++;
    await tester.pump();
    await tester.pump();

    verify(() => streamsBloc.add(const FetchLiveStreamsEvent())).called(1);
    verifyNever(() => remindersBloc.add(const FetchLiveRemindersEvent()));
  });

  testWidgets('pull gesture refreshes the empty live state', (tester) async {
    setPhoneSize(tester);
    FlutterSecureStorage.setMockInitialValues({});
    whenListen(
      streamsBloc,
      const Stream<ApiState<LiveCatalog>>.empty(),
      initialState: const ApiState<LiveCatalog>.failed('offline'),
    );
    final trigger = ValueNotifier<int>(0);
    addTearDown(trigger.dispose);

    await tester.pumpWidget(app(trigger));
    await tester.pump();
    await tester.pump();

    expect(find.text('Impossible de charger les directs'), findsOneWidget);
    clearInteractions(streamsBloc);

    await tester.fling(
      find.byType(SingleChildScrollView).first,
      const Offset(0, 350),
      1000,
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(trigger.value, 1);
    verify(() => streamsBloc.add(const FetchLiveStreamsEvent())).called(1);
  });

  testWidgets('live screen uses the dark palette', (tester) async {
    setPhoneSize(tester);
    FlutterSecureStorage.setMockInitialValues({});
    final trigger = ValueNotifier<int>(0);
    addTearDown(trigger.dispose);

    await tester.pumpWidget(app(trigger, theme: AppTheme.dark));
    await tester.pump();
    await tester.pump();

    final liveScaffold = tester.widget<Scaffold>(
      find.descendant(
        of: find.byType(LiveSreen),
        matching: find.byType(Scaffold),
      ),
    );
    expect(liveScaffold.backgroundColor, MyPalette.dark.canvas);
    final appBar = tester.widget<AppBar>(
      find.descendant(
        of: find.byType(LiveSreen),
        matching: find.byType(AppBar),
      ),
    );
    expect(appBar.backgroundColor, MyPalette.dark.canvas);
    final emptyTitle = tester.widget<Text>(find.text('Aucun direct en cours'));
    expect(emptyTitle.style?.color, MyPalette.dark.text);
  });

  testWidgets('inactive live screen ignores the refresh trigger', (
    tester,
  ) async {
    setPhoneSize(tester);
    FlutterSecureStorage.setMockInitialValues({});
    final trigger = ValueNotifier<int>(0);
    addTearDown(trigger.dispose);

    await tester.pumpWidget(app(trigger, isActive: false));
    await tester.pump();
    await tester.pump();

    clearInteractions(streamsBloc);
    clearInteractions(remindersBloc);

    trigger.value++;
    await tester.pump();
    await tester.pump();

    verifyNever(() => streamsBloc.add(const FetchLiveStreamsEvent()));
    verifyNever(() => remindersBloc.add(const FetchLiveRemindersEvent()));
  });
}
