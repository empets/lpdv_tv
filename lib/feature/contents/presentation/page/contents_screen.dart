import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/auth/presentation/page/parametres_screen.dart';
import 'package:lpdv_tv/feature/contents/domaine/entities/content_filters.dart';
import 'package:lpdv_tv/feature/contents/presentation/bloc/contents_catalog_bloc.dart';
import 'package:lpdv_tv/feature/contents/presentation/bloc/contents_catalog_event.dart';
import 'package:lpdv_tv/feature/contents/presentation/page/content_search_screen.dart';
import 'package:lpdv_tv/feature/contents/presentation/widget/content_card.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
import 'package:lpdv_tv/feature/home/presentation/page/content_detail_screen.dart';
import 'package:lpdv_tv/gen/assets.gen.dart';

class ContentsScreen extends StatelessWidget {
  const ContentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<ContentsCatalogBloc>()..add(const FetchContentsEvent()),
      child: const _ContentsView(),
    );
  }
}

class _ContentsView extends StatelessWidget {
  const _ContentsView();

  void _openDetail(
    BuildContext context,
    Content content,
    List<Content> contents,
  ) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) =>
            ContentDetailScreen(content: content, contentsList: contents),
      ),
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
        leading: const AppBackNavigator(),
        title: Text(
          'Contenus',
          style: GoogleFonts.roboto(
            color: palette.text,
            fontSize: 20.sp,
            fontWeight: FontWeight.w800,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Rechercher',
            icon: Icon(Icons.search_rounded, color: palette.text),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const ContentSearchScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          const _TypeFilters(),
          const _SortSelector(),
          Expanded(
            child: BlocBuilder<ContentsCatalogBloc, ApiState<PageContent>>(
              builder: (context, state) {
                if (state is LoadState<PageContent> ||
                    state is InitialState<PageContent>) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: MyColors.primaryOrange,
                    ),
                  );
                }
                if (state is FailedState<PageContent>) {
                  return _ErrorView(
                    message:
                        state.message ?? 'Impossible de charger les contenus.',
                    onRetry: () {
                      final bloc = context.read<ContentsCatalogBloc>();
                      bloc.add(
                        FetchContentsEvent(
                          type: bloc.currentType,
                          sort: bloc.currentSort,
                          page: bloc.currentPage,
                        ),
                      );
                    },
                  );
                }
                final page = state is SuccessState<PageContent>
                    ? state.data
                    : null;
                if (page == null || page.data.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.w),
                      child: Text(
                        'Aucun contenu trouvé.',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.roboto(
                          color: palette.muted,
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                  );
                }
                final contents = page.data;
                final lastPage = page.meta.lastPage < 1
                    ? 1
                    : page.meta.lastPage;
                return Column(
                  children: [
                    Expanded(
                      child: GridView.builder(
                        padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 8.h),
                        gridDelegate:
                            SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 12.h,
                              crossAxisSpacing: 12.w,
                              childAspectRatio: 0.72,
                            ),
                        itemCount: contents.length,
                        itemBuilder: (context, index) {
                          final content = contents[index];
                          return ContentCard(
                            content: content,
                            onTap: () =>
                                _openDetail(context, content, contents),
                          );
                        },
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 6.h,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TextButton(
                            onPressed: page.meta.page > 1
                                ? () => context.read<ContentsCatalogBloc>().add(
                                    ChangeContentsPageEvent(
                                      page.meta.page - 1,
                                    ),
                                  )
                                : null,
                            child: const Text('Précédent'),
                          ),
                          Text(
                            'Page ${page.meta.page} / $lastPage',
                            style: GoogleFonts.roboto(
                              color: palette.muted,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          TextButton(
                            onPressed: page.meta.page < lastPage
                                ? () => context.read<ContentsCatalogBloc>().add(
                                    ChangeContentsPageEvent(
                                      page.meta.page + 1,
                                    ),
                                  )
                                : null,
                            child: const Text('Suivant'),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _TypeFilters extends StatelessWidget {
  const _TypeFilters();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ContentsCatalogBloc, ApiState<PageContent>>(
      builder: (context, state) {
        final bloc = context.read<ContentsCatalogBloc>();
        final selected = bloc.currentType;
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          child: Row(
            children: [
              _FilterChip(
                label: 'Tous',
                selected: selected == null,
                onTap: () => bloc.add(const ChangeContentsTypeEvent(null)),
              ),
              for (final type in ContentType.values) ...[
                SizedBox(width: 8.w),
                _FilterChip(
                  label: type.label,
                  selected: selected == type.apiValue,
                  onTap: () =>
                      bloc.add(ChangeContentsTypeEvent(type.apiValue)),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 7.h),
        decoration: BoxDecoration(
          color: selected ? MyColors.primaryOrange : palette.surface,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: selected ? MyColors.primaryOrange : palette.border,
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.roboto(
            color: selected ? MyColors.primaryBlack : palette.text,
            fontSize: 12.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class _SortSelector extends StatelessWidget {
  const _SortSelector();

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return BlocBuilder<ContentsCatalogBloc, ApiState<PageContent>>(
      builder: (context, state) {
        final bloc = context.read<ContentsCatalogBloc>();
        final value = bloc.currentSort ?? ContentSort.recent.apiValue;
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 9.h),
          child: Row(
            children: [
              Text(
                'Trier :',
                style: GoogleFonts.roboto(
                  color: palette.muted,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(width: 6.w),
              DropdownButton<String>(
                value: value,
                underline: const SizedBox.shrink(),
                isDense: true,
                borderRadius: BorderRadius.circular(8.r),
                dropdownColor: palette.canvas,
                icon: Icon(Icons.keyboard_arrow_down),
                style: GoogleFonts.roboto(
                  color: palette.text,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                ),
                items: [
                  for (final sort in ContentSort.values)
                    DropdownMenuItem(
                      value: sort.apiValue,
                      child: Text(sort.label),
                    ),
                ],
                onChanged: (value) {
                  if (value != null) {
                    bloc.add(ChangeContentsSortEvent(value));
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.wifi_off_rounded, color: palette.muted, size: 36.r),
            SizedBox(height: 10.h),
            Text(
              message,
              textAlign: TextAlign.center,
              style: GoogleFonts.roboto(color: palette.muted, fontSize: 13.sp),
            ),
            SizedBox(height: 12.h),
            OutlinedButton(
              onPressed: onRetry,
              child: const Text('Réessayer'),
            ),
          ],
        ),
      ),
    );
  }
}
