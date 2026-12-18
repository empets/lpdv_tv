import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/feature/home/presentation/widget/live_teaser.dart';

class _RecordingObserver extends NavigatorObserver {
  final pushedRoutes = <Route<dynamic>>[];

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    pushedRoutes.add(route);
    super.didPush(route, previousRoute);
  }
}

Widget _wrap(Widget child, {NavigatorObserver? observer}) {
  return ScreenUtilInit(
    designSize: const Size(360, 690),
    minTextAdapt: true,
    builder: (_, _) => MaterialApp(
      navigatorObservers: [?observer],
      home: Scaffold(body: child),
    ),
  );
}

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets(
    'active teaser shows live label, pulsing red accent and chevron',
    (tester) async {
      await tester.pumpWidget(_wrap(const LiveTeaser(isLive: true)));
      // Laisse passer le délai d'entrée de l'animation avant les assertions.
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.text('EN DIRECT'), findsOneWidget);
      expect(find.text('Culte du Dimanche Matin'), findsOneWidget);
      expect(find.text('3 241 spectateurs'), findsOneWidget);
      expect(find.text('Aucun direct en cours'), findsNothing);
      expect(find.byIcon(Icons.chevron_right_rounded), findsOneWidget);
      expect(find.byType(Animate), findsWidgets);

      final playIcon = tester.widget<Icon>(
        find.byIcon(Icons.play_arrow_rounded),
      );
      expect(playIcon.color, MyColors.primaryWhite);

      final hasRedCircle = find.byWidgetPredicate(
        (widget) =>
            widget is Container &&
            widget.decoration is BoxDecoration &&
            (widget.decoration! as BoxDecoration).color == MyColors.primaryRed,
      );
      expect(hasRedCircle, findsWidgets);
    },
  );

  testWidgets(
    'grayed teaser shows muted no-live text, hides live content and is not animated',
    (tester) async {
      await tester.pumpWidget(_wrap(const LiveTeaser(isLive: false)));

      expect(find.text('Aucun direct en cours'), findsOneWidget);
      expect(find.text('EN DIRECT'), findsNothing);
      expect(find.text('Culte du Dimanche Matin'), findsNothing);
      expect(find.text('3 241 spectateurs'), findsNothing);
      expect(find.byIcon(Icons.chevron_right_rounded), findsNothing);
      expect(find.byType(Animate), findsNothing);

      final playIcon = tester.widget<Icon>(
        find.byIcon(Icons.play_arrow_rounded),
      );
      expect(playIcon.color, MyPalette.light.muted);

      final hasRedCircle = find.byWidgetPredicate(
        (widget) =>
            widget is Container &&
            widget.decoration is BoxDecoration &&
            (widget.decoration! as BoxDecoration).color == MyColors.primaryRed,
      );
      expect(hasRedCircle, findsNothing);
    },
  );

  testWidgets('grayed teaser tap triggers no navigation or action', (
    tester,
  ) async {
    final observer = _RecordingObserver();
    await tester.pumpWidget(
      _wrap(const LiveTeaser(isLive: false), observer: observer),
    );

    final teaser = find.byType(LiveTeaser);
    expect(
      find.descendant(of: teaser, matching: find.byType(GestureDetector)),
      findsNothing,
    );
    expect(
      find.descendant(of: teaser, matching: find.byType(InkWell)),
      findsNothing,
    );

    final pushesBeforeTap = observer.pushedRoutes.length;
    await tester.tap(teaser);
    await tester.pump();

    expect(observer.pushedRoutes.length, pushesBeforeTap);
  });
}
