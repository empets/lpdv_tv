import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:lpdv_tv/core/alerte/app_alert.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/verse_ref.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_bookmarks_bloc.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_bookmarks_event.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_bookmarks_state.dart';
import 'package:lpdv_tv/feature/bible/presentation/page/bible_reader_screen.dart';
import 'package:lpdv_tv/feature/bible/presentation/widget/bible_state_views.dart';
import 'package:lpdv_tv/gen/assets.gen.dart';

class BibleBookmarksScreen extends StatelessWidget {
  const BibleBookmarksScreen({super.key, this.translation});

  final String? translation;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<BibleBookmarksBloc>()..add(const LoadBibleMarksEvent()),
      child: _BibleBookmarksView(translation: translation),
    );
  }
}

class _BibleBookmarksView extends StatelessWidget {
  const _BibleBookmarksView({this.translation});

  final String? translation;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return BlocListener<BibleBookmarksBloc, BibleBookmarksState>(
      listenWhen: (previous, current) =>
          previous.actionError != current.actionError &&
          current.actionError != null,
      listener: (context, state) {
        AppAlert.showError(context, state.actionError ?? '');
      },
      child: Scaffold(
        backgroundColor: palette.canvas,
        appBar: AppBar(
          backgroundColor: palette.canvas,
          elevation: 0,
          leading: IconButton(
            tooltip: 'Retour',
            icon: SvgPicture.asset(
              assets.images.navigator.arrowBack.path,
              colorFilter: ColorFilter.mode(
                palette.text,
                BlendMode.srcIn,
              ),
            ),
            onPressed: () => Navigator.of(context).maybePop(),
          ),
          title: Text(
            'Marque-pages',
            style: GoogleFonts.roboto(
              color: palette.text,
              fontSize: 20.sp,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        body: BlocBuilder<BibleBookmarksBloc, BibleBookmarksState>(
          builder: (context, state) {
            final marksState = state.marks;
            if (marksState is InitialState<List<VerseRef>> ||
                marksState is LoadState<List<VerseRef>>) {
              return const BibleLoadingView();
            }
            if (marksState is FailedState<List<VerseRef>>) {
              return BibleErrorView(
                message: marksState.message,
                fallback: 'Impossible de charger les marque-pages.',
                onRetry: () => context.read<BibleBookmarksBloc>().add(
                  const LoadBibleMarksEvent(),
                ),
              );
            }
            final marks = marksState is SuccessState<List<VerseRef>>
                ? marksState.data
                : const <VerseRef>[];
            if (marks.isEmpty) {
              return const BibleEmptyView(
                message: 'Aucun marque-page.',
              );
            }
            return ListView.separated(
              padding: EdgeInsets.symmetric(vertical: 8.h),
              itemCount: marks.length,
              separatorBuilder: (_, _) => Divider(
                color: palette.divider,
                height: 1,
                indent: 16.w,
                endIndent: 16.w,
              ),
              itemBuilder: (context, index) {
                final mark = marks[index];
                return ListTile(
                  leading: Icon(
                    Icons.bookmark_rounded,
                    color: MyColors.primaryOrange,
                  ),
                  title: Text(
                    mark.reference,
                    style: GoogleFonts.roboto(
                      color: palette.text,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  trailing: Icon(
                    Icons.chevron_right_rounded,
                    color: palette.muted,
                  ),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => BibleReaderScreen(
                          initialBook: mark.book,
                          initialChapter: mark.chapter,
                          translation: translation,
                        ),
                      ),
                    );
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}
