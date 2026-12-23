import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/theme/app_theme.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
import 'package:lpdv_tv/feature/intervenants/presentation/widget/intervenant_card.dart';

void main() {
  testWidgets('IntervenantCard uses dark palette text colors', (tester) async {
    final intervenant = Intervenant(
      id: 'i-1',
      slug: 'pasteur',
      name: 'Jean Pasteur',
      roles: const ['orateur'],
    );

    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(390, 844),
        builder: (_, _) => MaterialApp(
          theme: AppTheme.dark,
          home: Scaffold(
            body: Center(child: IntervenantCard(intervenant: intervenant)),
          ),
        ),
      ),
    );
    await tester.pump();

    final name = tester.widget<Text>(find.text('Jean Pasteur'));
    expect(name.style?.color, MyPalette.dark.text);
    final role = tester.widget<Text>(find.text('Orateur'));
    expect(role.style?.color, MyPalette.dark.muted);
  });
}
