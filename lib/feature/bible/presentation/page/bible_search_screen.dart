import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:lpdv_tv/core/alerte/app_alert.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/bible/domaine/entities/bible_verse.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_search_bloc.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_search_event.dart';
import 'package:lpdv_tv/feature/bible/presentation/bloc/bible_search_state.dart';
import 'package:lpdv_tv/feature/bible/presentation/page/bible_reader_screen.dart';
import 'package:lpdv_tv/feature/bible/presentation/widget/bible_state_views.dart';
import 'package:lpdv_tv/gen/assets.gen.dart';

class BibleSearchScreen extends StatelessWidget {
  const BibleSearchScreen({super.key, this.translationCode});

  final String? translationCode;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<BibleSearchBloc>(),
      child: _BibleSearchView(translationCode: translationCode),
    );
  }
}

class _BibleSearchView extends StatefulWidget {
  const _BibleSearchView({this.translationCode});

  final String? translationCode;

  @override
  State<_BibleSearchView> createState() => _BibleSearchViewState();
}

class _BibleSearchViewState extends State<_BibleSearchView> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit(String value) {
    context.read<BibleSearchBloc>().add(
      SubmitBibleSearchEvent(value, translation: widget.translationCode),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return Scaffold(
      backgroundColor: palette.canvas,
      appBar: AppBar(
        backgroundColor: palette.canvas,
        elevation: 0,
       leading:   IconButton(
        tooltip: 'Retour',
        icon: SvgPicture.asset(assets.images.navigator.arrowBack.path, colorFilter: ColorFilter.mode(
            palette.text,
            BlendMode.srcIn,),),
        onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: Text(
          'Recherche biblique',
          style: GoogleFonts.roboto(
            color: palette.text,
            fontSize: 20.sp,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: BlocListener<BibleSearchBloc, BibleSearchState>(
        listenWhen: (previous, current) =>
            previous.loadMoreError != current.loadMoreError &&
            current.loadMoreError != null,
        listener: (context, state) {
          AppAlert.showError(context, state.loadMoreError ?? '');
        },
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 8.h),
              child: TextField(
                controller: _controller,
                textInputAction: TextInputAction.search,
                onSubmitted: _submit,
                style: TextStyle(color: palette.text),
                decoration: InputDecoration(
                  hintText: 'Rechercher un verset...',
                  hintStyle: TextStyle(color: palette.muted),
                  prefixIcon: Icon(Icons.search_rounded, color: palette.muted),
                  suffixIcon: IconButton(
                    tooltip: 'Rechercher',
                    icon: Icon(
                      Icons.arrow_forward_rounded,
                      color: palette.muted,
                    ),
                    onPressed: () => _submit(_controller.text),
                  ),
                  filled: true,
                  fillColor: palette.surface,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14.r),
                    borderSide: BorderSide(color: palette.border),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14.r),
                    borderSide: BorderSide(color: palette.border),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14.r),
                    borderSide: const BorderSide(
                      color: MyColors.primaryOrange,
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: BlocBuilder<BibleSearchBloc, BibleSearchState>(
                builder: (context, state) {
                  final results = state.results;
                  if (results is InitialState<List<BibleVerse>>) {
                    return const BibleEmptyView(
                      message: 'Saisissez un mot ou une référence.',
                    );
                  }
                  if (results is LoadState<List<BibleVerse>>) {
                    return const BibleLoadingView();
                  }
                  if (results is FailedState<List<BibleVerse>>) {
                    return BibleErrorView(
                      message: results.message,
                      fallback: 'La recherche a échoué.',
                      onRetry: () => context.read<BibleSearchBloc>().add(
                        const RetryBibleSearchEvent(),
                      ),
                    );
                  }
                  final verses = results is SuccessState<List<BibleVerse>>
                      ? results.data
                      : const <BibleVerse>[];
                  if (verses.isEmpty) {
                    return const BibleEmptyView(
                      message: 'Aucun verset trouvé.',
                    );
                  }
                  final hasMore = verses.length < state.total;
                  return ListView.builder(
                    padding: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 24.h),
                    itemCount: verses.length + 1,
                    itemBuilder: (context, index) {
                      if (index == verses.length) {
                        if (state.isLoadingMore) {
                          return Padding(
                            padding: EdgeInsets.symmetric(vertical: 12.h),
                            child: const Center(
                              child: CircularProgressIndicator(
                                color: MyColors.primaryOrange,
                              ),
                            ),
                          );
                        }
                        if (!hasMore) return const SizedBox.shrink();
                        return Padding(
                          padding: EdgeInsets.symmetric(vertical: 8.h),
                          child: OutlinedButton(
                            onPressed: () {
                              context.read<BibleSearchBloc>().add(
                                const LoadMoreBibleSearchEvent(),
                              );
                            },
                            child: const Text('Charger plus'),
                          ),
                        );
                      }
                      final verse = verses[index];
                      return InkWell(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => BibleReaderScreen(
                                initialBook: verse.book,
                                initialChapter: verse.chapter,
                                translation: widget.translationCode,
                              ),
                            ),
                          );
                        },
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 10.h),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                verse.reference,
                                style: GoogleFonts.roboto(
                                  color: MyColors.primaryOrange,
                                  fontSize: 13.sp,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              SizedBox(height: 3.h),
                              Text(
                                verse.text,
                                style: GoogleFonts.roboto(
                                  color: palette.text,
                                  fontSize: 14.sp,
                                  height: 1.4,
                                ),
                              ),
                              Divider(color: palette.divider, height: 20.h),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
