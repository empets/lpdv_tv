import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/auth/presentation/page/parametres_screen.dart';
import 'package:lpdv_tv/feature/contents/domaine/entities/content_filters.dart';
import 'package:lpdv_tv/feature/contents/domaine/entities/search_result.dart';
import 'package:lpdv_tv/feature/contents/presentation/bloc/content_search_bloc.dart';
import 'package:lpdv_tv/feature/contents/presentation/bloc/content_search_event.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';
import 'package:lpdv_tv/feature/home/domaine/usecase/get_categorie_content_by_idorslug_usecase.dart';
import 'package:lpdv_tv/feature/home/presentation/page/content_detail_screen.dart';

class ContentSearchScreen extends StatelessWidget {
  const ContentSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ContentSearchBloc>(),
      child: const _SearchView(),
    );
  }
}

class _SearchView extends StatefulWidget {
  const _SearchView();

  @override
  State<_SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<_SearchView> {
  final TextEditingController _controller = TextEditingController();
  String? _selectedType;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    context.read<ContentSearchBloc>().add(
      SearchContentsEvent(query: _controller.text, type: _selectedType),
    );
  }

  void _selectType(String? type) {
    if (_selectedType == type) return;
    setState(() => _selectedType = type);
    context.read<ContentSearchBloc>().add(ChangeSearchTypeEvent(type));
  }

  Future<void> _openHit(SearchHit hit) async {
    Content? content;
    try {
      final result = await getIt<GetCategoriesContentsByIdSlugUsecase>()(
        hit.id,
      );
      result.fold((_) {}, (data) => content = data);
    } on Object catch (_) {
      content = null;
    }
    final resolved =
        content ??
        Content(
          id: hit.id,
          title: hit.title,
          slug: '',
          type: hit.type,
        );
    if (!mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) =>
            ContentDetailScreen(content: resolved, contentsList: [resolved]),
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
          'Recherche',
          style: GoogleFonts.roboto(
            color: palette.text,
            fontSize: 20.sp,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 4.h),
            child: TextField(
              controller: _controller,
              textInputAction: TextInputAction.search,
              onSubmitted: (_) => _submit(),
              style: TextStyle(color: palette.text),
              decoration: InputDecoration(
                hintText: 'Rechercher un contenu...',
                hintStyle: TextStyle(color: palette.muted),
                prefixIcon: Icon(Icons.search_rounded, color: palette.muted),
                suffixIcon: IconButton(
                  tooltip: 'Rechercher',
                  icon: const Icon(
                    Icons.arrow_circle_right_rounded,
                    color: MyColors.primaryOrange,
                  ),
                  onPressed: _submit,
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
                  borderSide: const BorderSide(color: MyColors.primaryOrange),
                ),
              ),
            ),
          ),
          _SearchTypeFilters(
            selectedType: _selectedType,
            onChanged: _selectType,
          ),
          Expanded(
            child: BlocBuilder<ContentSearchBloc, ApiState<SearchResult>>(
              builder: (context, state) {
                if (state is InitialState<SearchResult>) {
                  return Center(
                    child: Text(
                      'Saisissez un mot-clé pour rechercher.',
                      style: GoogleFonts.roboto(
                        color: palette.muted,
                        fontSize: 13.sp,
                      ),
                    ),
                  );
                }
                if (state is LoadState<SearchResult>) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: MyColors.primaryOrange,
                    ),
                  );
                }
                if (state is FailedState<SearchResult>) {
                  return Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.w),
                      child: Text(
                        state.message ??
                            'La recherche a échoué. Veuillez réessayer.',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.roboto(
                          color: MyColors.primaryRed,
                          fontSize: 13.sp,
                        ),
                      ),
                    ),
                  );
                }
                final result = state is SuccessState<SearchResult>
                    ? state.data
                    : null;
                if (result == null || result.data.isEmpty) {
                  return Center(
                    child: Text(
                      'Aucun résultat.',
                      style: GoogleFonts.roboto(
                        color: palette.muted,
                        fontSize: 13.sp,
                      ),
                    ),
                  );
                }
                final meta = result.meta;
                final rawMaxPage = meta.perPage <= 0
                    ? 1
                    : (meta.total / meta.perPage).ceil();
                final maxPage = rawMaxPage < 1 ? 1 : rawMaxPage;
                return Column(
                  children: [
                    Expanded(
                      child: ListView.separated(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                          vertical: 8.h,
                        ),
                        itemCount: result.data.length,
                        separatorBuilder: (_, _) => SizedBox(height: 8.h),
                        itemBuilder: (context, index) {
                          final hit = result.data[index];
                          return _SearchHitTile(
                            hit: hit,
                            onTap: () => _openHit(hit),
                          );
                        },
                      ),
                    ),
                    if (meta.total > meta.perPage)
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 6.h,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TextButton(
                              onPressed: meta.page > 1
                                  ? () => context
                                        .read<ContentSearchBloc>()
                                        .add(
                                          ChangeSearchPageEvent(meta.page - 1),
                                        )
                                  : null,
                              child: const Text('Précédent'),
                            ),
                            Text(
                              'Page ${meta.page} / $maxPage',
                              style: GoogleFonts.roboto(
                                color: palette.muted,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            TextButton(
                              onPressed: meta.page < maxPage
                                  ? () => context
                                        .read<ContentSearchBloc>()
                                        .add(
                                          ChangeSearchPageEvent(meta.page + 1),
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

class _SearchTypeFilters extends StatelessWidget {
  const _SearchTypeFilters({
    required this.selectedType,
    required this.onChanged,
  });

  final String? selectedType;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
      child: Row(
        children: [
          _SearchFilterChip(
            label: 'Tous',
            selected: selectedType == null,
            onTap: () => onChanged(null),
          ),
          for (final type in ContentType.values) ...[
            SizedBox(width: 8.w),
            _SearchFilterChip(
              label: type.label,
              selected: selectedType == type.apiValue,
              onTap: () => onChanged(type.apiValue),
            ),
          ],
        ],
      ),
    );
  }
}

class _SearchFilterChip extends StatelessWidget {
  const _SearchFilterChip({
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

class _SearchHitTile extends StatelessWidget {
  const _SearchHitTile({required this.hit, required this.onTap});

  final SearchHit hit;
  final VoidCallback onTap;

  String get _typeLabel => switch (hit.type) {
    'video' => 'Vidéo',
    'audio' => 'Audio',
    'article' => 'Article',
    _ => hit.type.isEmpty ? 'Contenu' : hit.type,
  };

  IconData get _icon => switch (hit.type) {
    'video' => Icons.play_circle_outline_rounded,
    'audio' => Icons.headphones_rounded,
    'article' => Icons.article_outlined,
    _ => Icons.description_outlined,
  };

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return Material(
      color: palette.surface,
      borderRadius: BorderRadius.circular(12.r),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: palette.border,
          child: Icon(_icon, color: MyColors.primaryOrange),
        ),
        title: Text(
          hit.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.roboto(
            color: palette.text,
            fontSize: 13.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        subtitle: Text(
          _typeLabel,
          style: GoogleFonts.roboto(
            color: palette.muted,
            fontSize: 11.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing: Icon(Icons.chevron_right_rounded, color: palette.muted),
      ),
    );
  }
}
