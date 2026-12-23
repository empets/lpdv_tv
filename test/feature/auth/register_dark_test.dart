import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/theme/app_theme.dart';
import 'package:lpdv_tv/feature/auth/domaine/usecase/authen_register_usecase.dart';
import 'package:lpdv_tv/feature/auth/presentation/page/register_screen.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthenRegisterUsecase extends Mock
    implements AuthenRegisterUsecase {}

void main() {
  setUp(() {
    getIt.registerFactory<AuthenRegisterUsecase>(
      () => _MockAuthenRegisterUsecase(),
    );
  });

  tearDown(getIt.reset);

  testWidgets('date picker keeps dark brightness in dark theme', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(390, 844),
        builder: (_, _) =>
            MaterialApp(theme: AppTheme.dark, home: const RegisterScreen()),
      ),
    );
    await tester.pump();

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Jean Dupont');
    await tester.enterText(fields.at(1), 'user@example.com');
    await tester.enterText(fields.at(2), 'Password1!');
    await tester.pump();
    await tester.tap(find.text('Continuer'));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.calendar_today_rounded));
    await tester.pumpAndSettle();

    expect(find.byType(DatePickerDialog), findsOneWidget);
    final dialogContext = tester.element(find.byType(DatePickerDialog));
    expect(Theme.of(dialogContext).brightness, Brightness.dark);
    expect(Theme.of(dialogContext).colorScheme.brightness, Brightness.dark);
  });
}
