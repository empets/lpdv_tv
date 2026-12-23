import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/feature/app_version/domaine/entities/app_version.dart';
import 'package:lpdv_tv/feature/app_version/presentation/page/app_version_optional_dialog.dart';

void main() {
  Future<void> pumpDialog(
    WidgetTester tester, {
    required VoidCallback onLater,
    required VoidCallback onUpdate,
  }) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(360, 690),
        builder: (_, _) => MaterialApp(
          home: Builder(
            builder: (context) => Scaffold(
              body: Center(
                child: ElevatedButton(
                  onPressed: () => showDialog<void>(
                    context: context,
                    barrierDismissible: true,
                    builder: (_) => AppVersionOptionalDialog(
                      version: const AppVersion(1, 4, 0),
                      onLater: onLater,
                      onUpdate: onUpdate,
                    ),
                  ),
                  child: const Text('Ouvrir'),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Ouvrir'));
    await tester.pumpAndSettle();
  }

  testWidgets('shows title, version message and both actions', (tester) async {
    await pumpDialog(tester, onLater: () {}, onUpdate: () {});

    expect(find.byType(AppVersionOptionalDialog), findsOneWidget);
    expect(find.text(AppVersionOptionalDialog.titleText), findsOneWidget);
    expect(find.textContaining('1.4.0'), findsOneWidget);
    expect(find.text(AppVersionOptionalDialog.laterText), findsOneWidget);
    expect(find.text(AppVersionOptionalDialog.updateText), findsOneWidget);
  });

  testWidgets('calls the matching callback for each action', (tester) async {
    var later = 0;
    var update = 0;
    await pumpDialog(tester, onLater: () => later++, onUpdate: () => update++);

    await tester.tap(find.text(AppVersionOptionalDialog.laterText));
    await tester.pumpAndSettle();
    expect(later, 1);
    expect(update, 0);

    await tester.pumpWidget(const SizedBox());
    await pumpDialog(tester, onLater: () => later++, onUpdate: () => update++);
    await tester.tap(find.text(AppVersionOptionalDialog.updateText));
    await tester.pumpAndSettle();
    expect(update, 1);
  });

  testWidgets('can be dismissed by the system back', (tester) async {
    await pumpDialog(tester, onLater: () {}, onUpdate: () {});

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(find.byType(AppVersionOptionalDialog), findsNothing);
    expect(find.text('Ouvrir'), findsOneWidget);
  });
}
