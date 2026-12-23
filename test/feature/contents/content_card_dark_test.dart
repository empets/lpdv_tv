import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/theme/app_theme.dart';
import 'package:lpdv_tv/feature/contents/presentation/widget/content_card.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
import 'package:lpdv_tv/feature/library/domaine/entities/book.dart';
import 'package:lpdv_tv/feature/library/presentation/widget/book_card.dart';

void main() {
  Widget app(Widget card) => ScreenUtilInit(
    designSize: const Size(390, 844),
    builder: (_, _) => MaterialApp(
      theme: AppTheme.dark,
      home: Scaffold(body: Center(child: card)),
    ),
  );

  testWidgets('ContentCard uses dark palette surfaces and text', (
    tester,
  ) async {
    await tester.pumpWidget(
      app(
        SizedBox(
          width: 200,
          child: ContentCard(
            content: Content(
              id: 'c-1',
              title: 'Titre contenu',
              slug: 'titre-contenu',
              type: 'video',
              durationSeconds: 120,
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    final material = tester.widget<Material>(
      find
          .descendant(
            of: find.byType(ContentCard),
            matching: find.byType(Material),
          )
          .first,
    );
    expect(material.color, MyPalette.dark.surface);
    final title = tester.widget<Text>(find.text('Titre contenu'));
    expect(title.style?.color, MyPalette.dark.text);
  });

  testWidgets('BookCard uses dark palette surfaces and text', (tester) async {
    await tester.pumpWidget(
      app(
        SizedBox(
          width: 200,
          child: BookCard(
            book: Book(
              id: 'b-1',
              slug: 'livre',
              title: 'Titre livre',
              format: 'pdf',
              isFree: true,
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    final material = tester.widget<Material>(
      find
          .descendant(
            of: find.byType(BookCard),
            matching: find.byType(Material),
          )
          .first,
    );
    expect(material.color, MyPalette.dark.surface);
    final title = tester.widget<Text>(find.text('Titre livre'));
    expect(title.style?.color, MyPalette.dark.text);
  });
}
