import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/feature/feature_update/domaine/entities/feature_update.dart';
import 'package:lpdv_tv/feature/feature_update/presentation/page/feature_update_optional_dialog.dart';

void main() {
  const update = FeatureUpdate(
    id: 'feature-1',
    title: 'Nouveau lecteur',
    description: 'Une nouvelle expérience de lecture.',
    isRequired: false,
  );

  Future<void> pumpOpener(WidgetTester tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(360, 690),
        builder: (_, child) => MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () =>
                    FeatureUpdateOptionalDialog.show(context, update),
                child: const Text('ouvrir'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('ouvrir'));
    await tester.pumpAndSettle();
  }

  testWidgets('shows the title, the description and both actions', (
    tester,
  ) async {
    await pumpOpener(tester);

    expect(find.byType(FeatureUpdateOptionalDialog), findsOneWidget);
    expect(find.text('Nouveau lecteur'), findsOneWidget);
    expect(find.text('Une nouvelle expérience de lecture.'), findsOneWidget);
    expect(find.widgetWithText(TextButton, 'Plus tard'), findsOneWidget);
    expect(find.widgetWithText(FilledButton, 'Découvrir'), findsOneWidget);
  });

  testWidgets('tapping outside the dialog closes it', (tester) async {
    await pumpOpener(tester);

    await tester.tapAt(const Offset(5, 5));
    await tester.pumpAndSettle();

    expect(find.byType(FeatureUpdateOptionalDialog), findsNothing);
  });

  testWidgets('the system back closes the dialog', (tester) async {
    await pumpOpener(tester);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(find.byType(FeatureUpdateOptionalDialog), findsNothing);
  });

  testWidgets('Plus tard and Découvrir close the dialog', (tester) async {
    await pumpOpener(tester);
    await tester.tap(find.text('Plus tard'));
    await tester.pumpAndSettle();
    expect(find.byType(FeatureUpdateOptionalDialog), findsNothing);

    await tester.tap(find.text('ouvrir'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Découvrir'));
    await tester.pumpAndSettle();
    expect(find.byType(FeatureUpdateOptionalDialog), findsNothing);
  });
}
