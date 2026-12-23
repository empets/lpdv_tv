import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:lpdv_tv/core/alerte/app_alert.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_book.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_chapter.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_translation.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_verse.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/verse_ref.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_bookmarks_bloc.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_bookmarks_event.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_bookmarks_state.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_reader_bloc.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_reader_event.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_reader_state.dart';
import 'package:lpdv_tv/feature/bible/presentation/page/bible_bookmarks_screen.dart';
import 'package:lpdv_tv/feature/bible/presentation/page/bible_search_screen.dart';
import 'package:lpdv_tv/feature/bible/presentation/page/reading_plans_screen.dart';
import 'package:lpdv_tv/feature/bible/presentation/widget/bible_state_views.dart';
import 'package:lpdv_tv/gen/assets.gen.dart';

class BibleReaderScreen extends StatelessWidget {
  const BibleReaderScreen({
    super.key,
    this.initialBook,
    this.initialChapter,
    this.translation,
  });

  final String? initialBook;
  final int? initialChapter;
  final String? translation;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => getIt<BibleReaderBloc>()
            ..add(
              LoadBibleEvent(
                initialBook: initialBook,
                initialChapter: initialChapter,
                translation: translation,
              ),
            ),
        ),
        BlocProvider(
          create: (_) =>
              getIt<BibleBookmarksBloc>()..add(const LoadBibleMarksEvent()),
        ),
      ],
      child: const _BibleReaderView(),
    );
  }
}

class _BibleReaderView extends StatelessWidget {
  const _BibleReaderView();

  @override
  Widget build(BuildContext context) {
    return BlocListener<BibleBookmarksBloc, BibleBookmarksState>(
      listenWhen: (previous, current) =>
          previous.actionError != current.actionError &&
          current.actionError != null,
      listener: (context, state) {
        AppAlert.showError(context, state.actionError ?? '');
      },
      child: BlocBuilder<BibleReaderBloc, BibleReaderState>(
        builder: (context, state) {
          final canPopRoute =
              state.selectedBook == null && state.selectedChapter == null;
          return PopScope(
            canPop: canPopRoute,
            onPopInvokedWithResult: (didPop, _) {
              if (!didPop) {
                context.read<BibleReaderBloc>().add(
                  const NavigateBackBibleEvent(),
                );
              }
            },
            child: Scaffold(
              backgroundColor: MyPalette.of(context).canvas,
              appBar: _buildAppBar(context, state, canPopRoute),
              body: SafeArea(top: false, child: _buildBody(context, state)),
            ),
          );
        },
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(
    BuildContext context,
    BibleReaderState state,
    bool canPopRoute,
  ) {
    final palette = MyPalette.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final translationsState = state.translations;
    final translations = translationsState is SuccessState<List<BibleTranslation>>
        ? translationsState.data
        : const <BibleTranslation>[];
    return AppBar(
      backgroundColor: palette.canvas,
      elevation: 0,
      leading:  IconButton(
        tooltip: 'Retour',
        icon: SvgPicture.asset(assets.images.navigator.arrowBack.path, colorFilter: ColorFilter.mode(
            isDark ? Colors.white : Colors.black,
            BlendMode.srcIn,),),
        onPressed: () {
          if (canPopRoute) {
            Navigator.of(context).maybePop();
          } else {
            context.read<BibleReaderBloc>().add(
              const NavigateBackBibleEvent(),
            );
          }
        },
      ),
      title: Text(
        'Bible',
        style: GoogleFonts.roboto(
          color: palette.text,
          fontSize: 20.sp,
          fontWeight: FontWeight.w800,
        ),
      ),
      actions: [
        if (translations.isNotEmpty && state.selectedTranslation != null)
          PopupMenuButton<String>(
            tooltip: 'Traduction',
            initialValue: state.selectedTranslation?.code,
            color: palette.canvas,
            borderRadius: BorderRadius.circular(13.r),
            onSelected: (code) {
              context.read<BibleReaderBloc>().add(
                SelectTranslationEvent(code),
              );
            },
            itemBuilder: (_) => translations
                .map(
                  (translation) => PopupMenuItem<String>(
                    value: translation.code,
                    child: Text('${translation.code} - ${translation.name}'),
                  ),
                )
                .toList(),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.w),
              child: Row(
                children: [
                  Text(
                    state.selectedTranslation?.code ?? '',
                    style: GoogleFonts.roboto(
                      color: palette.text,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Icon(Icons.arrow_drop_down_rounded, color: palette.muted),
                ],
              ),
            ),
          ),
        IconButton(
          tooltip: 'Rechercher',
          icon: Icon(Icons.search_rounded, color: palette.text),
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => BibleSearchScreen(
                  translationCode: state.selectedTranslation?.code,
                ),
              ),
            );
          },
        ),
        IconButton(
          tooltip: 'Marque-pages',
          icon: Icon(Icons.bookmarks_outlined, color: palette.text),
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => BibleBookmarksScreen(
                  translation: state.selectedTranslation?.code,
                ),
              ),
            );
          },
        ),
        IconButton(
          tooltip: 'Plans de lecture',
          icon: Icon(Icons.event_note_outlined, color: palette.text),
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const ReadingPlansScreen(),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildBody(BuildContext context, BibleReaderState state) {
    final translationsState = state.translations;
    if (translationsState is InitialState<List<BibleTranslation>> ||
        translationsState is LoadState<List<BibleTranslation>>) {
      return const BibleLoadingView();
    }
    if (translationsState is FailedState<List<BibleTranslation>>) {
      return BibleErrorView(
        message: translationsState.message,
        fallback: 'Impossible de charger les traductions.',
        onRetry: () => context.read<BibleReaderBloc>().add(
          const RetryBibleReaderEvent(),
        ),
      );
    }

    final selectedBook = state.selectedBook;
    if (selectedBook == null) {
      return _BooksView(state: state);
    }
    final selectedChapter = state.selectedChapter;
    if (selectedChapter == null) {
      return _ChaptersView(state: state, book: selectedBook);
    }
    return _VersesView(
      state: state,
      book: selectedBook,
      chapter: selectedChapter,
    );
  }
}

class _BooksView extends StatelessWidget {
  const _BooksView({required this.state});

  final BibleReaderState state;

  @override
  Widget build(BuildContext context) {
    final booksState = state.books;
    if (booksState is InitialState<List<BibleBook>> ||
        booksState is LoadState<List<BibleBook>>) {
      return const BibleLoadingView();
    }
    if (booksState is FailedState<List<BibleBook>>) {
      return BibleErrorView(
        message: booksState.message,
        fallback: 'Impossible de charger les livres.',
        onRetry: () => context.read<BibleReaderBloc>().add(
          const RetryBibleReaderEvent(),
        ),
      );
    }
    final books = booksState is SuccessState<List<BibleBook>>
        ? booksState.data
        : const <BibleBook>[];
    if (books.isEmpty) {
      return const BibleEmptyView(message: 'Aucun livre disponible.');
    }
    final palette = MyPalette.of(context);
    final oldTestament = books.where((b) => b.testament == 'AT').toList();
    final newTestament = books.where((b) => b.testament == 'NT').toList();
    final others = books
        .where((b) => b.testament != 'AT' && b.testament != 'NT')
        .toList();

    Widget section(String title, List<BibleBook> items) {
      if (items.isEmpty) return const SizedBox.shrink();
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 6.h),
            child: Text(
              title,
              style: GoogleFonts.roboto(
                color: palette.text,
                fontSize: 14.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          for (final book in items)
            ListTile(
              title: Text(
                book.displayName,
                style: GoogleFonts.roboto(
                  color: palette.text,
                  fontSize: 15.sp,
                ),
              ),
              subtitle: book.chapters == null
                  ? null
                  : Text(
                      '${book.chapters} chapitres',
                      style: GoogleFonts.roboto(
                        color: palette.muted,
                        fontSize: 12.sp,
                      ),
                    ),
              trailing: Icon(
                Icons.chevron_right_rounded,
                color: palette.muted,
              ),
              onTap: () {
                context.read<BibleReaderBloc>().add(SelectBookEvent(book));
              },
            ),
        ],
      );
    }

    return ListView(
      padding: EdgeInsets.only(bottom: 24.h),
      children: [
        section('Ancien Testament', oldTestament),
        section('Nouveau Testament', newTestament),
        section('Autres livres', others),
      ],
    );
  }
}

class _ChaptersView extends StatelessWidget {
  const _ChaptersView({required this.state, required this.book});

  final BibleReaderState state;
  final BibleBook book;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    final chaptersState = state.chapters;
    if (chaptersState is InitialState<List<BibleChapter>> ||
        chaptersState is LoadState<List<BibleChapter>>) {
      return const BibleLoadingView();
    }
    if (chaptersState is FailedState<List<BibleChapter>>) {
      return BibleErrorView(
        message: chaptersState.message,
        fallback: 'Impossible de charger les chapitres.',
        onRetry: () => context.read<BibleReaderBloc>().add(
          const RetryBibleReaderEvent(),
        ),
      );
    }
    final chapters = chaptersState is SuccessState<List<BibleChapter>>
        ? chaptersState.data
        : const <BibleChapter>[];
    if (chapters.isEmpty) {
      return const BibleEmptyView(message: 'Aucun chapitre disponible.');
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 8.h),
          child: Text(
            '${book.displayName} — Chapitres',
            style: GoogleFonts.roboto(
              color: palette.text,
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        Expanded(
          child: GridView.builder(
            padding: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 24.h),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              mainAxisSpacing: 10.h,
              crossAxisSpacing: 10.w,
            ),
            itemCount: chapters.length,
            itemBuilder: (context, index) {
              final chapter = chapters[index];
              return Material(
                color: palette.surface,
                borderRadius: BorderRadius.circular(12.r),
                child: InkWell(
                  borderRadius: BorderRadius.circular(12.r),
                  onTap: () {
                    context.read<BibleReaderBloc>().add(
                      SelectChapterEvent(chapter),
                    );
                  },
                  child: Center(
                    child: Text(
                      '${chapter.chapter}',
                      style: GoogleFonts.roboto(
                        color: palette.text,
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _VersesView extends StatelessWidget {
  const _VersesView({
    required this.state,
    required this.book,
    required this.chapter,
  });

  final BibleReaderState state;
  final BibleBook book;
  final BibleChapter chapter;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    final chaptersState = state.chapters;
    final chapters = chaptersState is SuccessState<List<BibleChapter>>
        ? chaptersState.data
        : const <BibleChapter>[];
    final index = chapters.indexWhere((c) => c.chapter == chapter.chapter);
    final hasPrevious = index > 0;
    final hasNext = index != -1 && index < chapters.length - 1;

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
          child: Row(
            children: [
              IconButton(
                tooltip: 'Chapitre précédent',
                icon: Icon(Icons.chevron_left_rounded, color: palette.text),
                onPressed: hasPrevious
                    ? () => context.read<BibleReaderBloc>().add(
                        const GoToPreviousChapterEvent(),
                      )
                    : null,
              ),
              Expanded(
                child: Text(
                  '${book.displayName} ${chapter.chapter}',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.roboto(
                    color: palette.text,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              IconButton(
                tooltip: 'Chapitre suivant',
                icon: Icon(Icons.chevron_right_rounded, color: palette.text),
                onPressed: hasNext
                    ? () => context.read<BibleReaderBloc>().add(
                        const GoToNextChapterEvent(),
                      )
                    : null,
              ),
            ],
          ),
        ),
        Expanded(
          child: BlocBuilder<BibleBookmarksBloc, BibleBookmarksState>(
            builder: (context, marksState) {
              final versesState = state.verses;
              if (versesState is InitialState<List<BibleVerse>> ||
                  versesState is LoadState<List<BibleVerse>>) {
                return const BibleLoadingView();
              }
              if (versesState is FailedState<List<BibleVerse>>) {
                return BibleErrorView(
                  message: versesState.message,
                  fallback: 'Impossible de charger les versets.',
                  onRetry: () => context.read<BibleReaderBloc>().add(
                    const RetryBibleReaderEvent(),
                  ),
                );
              }
              final verses = versesState is SuccessState<List<BibleVerse>>
                  ? versesState.data
                  : const <BibleVerse>[];
              if (verses.isEmpty) {
                return const BibleEmptyView(
                  message: 'Aucun verset disponible.',
                );
              }
              final marks = marksState.marks is SuccessState<List<VerseRef>>
                  ? (marksState.marks as SuccessState<List<VerseRef>>).data
                  : const <VerseRef>[];
              return ListView.builder(
                padding: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 24.h),
                itemCount: verses.length,
                itemBuilder: (context, index) {
                  final verse = verses[index];
                  final key =
                      '${verse.bookKey}:${verse.chapter}:${verse.verse}';
                  final isMarked = marks.any((mark) => mark.key == key);
                  final isPending = marksState.pendingKeys.contains(key);
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 6.h),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 24.w,
                                child: Text(
                                  '${verse.verse}',
                                  style: GoogleFonts.roboto(
                                    color: MyColors.primaryOrange,
                                    fontSize: 13.sp,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  verse.text,
                                  style: GoogleFonts.roboto(
                                    color: palette.text,
                                    fontSize: 14.sp,
                                    height: 1.45,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          tooltip: isMarked
                              ? 'Retirer le marque-page'
                              : 'Marquer ce verset',
                          iconSize: 18.r,
                          icon: Icon(
                            isMarked
                                ? Icons.bookmark_rounded
                                : Icons.bookmark_border_rounded,
                            color: isMarked
                                ? MyColors.primaryOrange
                                : palette.muted,
                          ),
                          onPressed: isPending
                              ? null
                              : () {
                                  context.read<BibleBookmarksBloc>().add(
                                    ToggleBibleMarkEvent(
                                      book: verse.bookKey,
                                      chapter: verse.chapter,
                                      verse: verse.verse,
                                    ),
                                  );
                                },
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
