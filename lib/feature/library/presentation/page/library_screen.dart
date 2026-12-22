import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/auth/presentation/page/parametres_screen.dart';
import 'package:lpdv_tv/feature/library/domaine/entities/book.dart';
import 'package:lpdv_tv/feature/library/domaine/entities/book_filters.dart';
import 'package:lpdv_tv/feature/library/presentation/bloc/library_browse_bloc.dart';
import 'package:lpdv_tv/feature/library/presentation/bloc/library_browse_event.dart';
import 'package:lpdv_tv/feature/library/presentation/page/book_detail_screen.dart';
import 'package:lpdv_tv/feature/library/presentation/widget/book_card.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<LibraryBrowseBloc>()..add(const FetchLibraryBooksEvent()),
      child: const _LibraryView(),
    );
  }
}

class _LibraryView extends StatefulWidget {
  const _LibraryView();

  @override
  State<_LibraryView> createState() => _LibraryViewState();
}

class _LibraryViewState extends State<_LibraryView> {
  final TextEditingController _controller = TextEditingController();
  String? _selectedFormat;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    setState(() {});
    context.read<LibraryBrowseBloc>().add(ChangeLibrarySearchEvent(value));
  }

  void _clearSearch() {
    _controller.clear();
    setState(() {});
    context.read<LibraryBrowseBloc>().add(
      const ChangeLibrarySearchEvent(''),
    );
  }

  void _selectFormat(String? format) {
    if (_selectedFormat == format) return;
    setState(() => _selectedFormat = format);
    context.read<LibraryBrowseBloc>().add(ChangeLibraryFormatEvent(format));
  }

  void _openDetail(BuildContext context, Book book) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => BookDetailScreen(book: book),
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
          'Librairie',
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
              onChanged: _onSearchChanged,
              textInputAction: TextInputAction.search,
              style: TextStyle(color: palette.text),
              decoration: InputDecoration(
                hintText: 'Rechercher un ouvrage...',
                hintStyle: TextStyle(color: palette.muted),
                prefixIcon: Icon(Icons.search_rounded, color: palette.muted),
                suffixIcon: _controller.text.isEmpty
                    ? null
                    : IconButton(
                        tooltip: 'Effacer',
                        icon: Icon(Icons.close_rounded, color: palette.muted),
                        onPressed: _clearSearch,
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
          _FormatFilters(
            selectedFormat: _selectedFormat,
            onChanged: _selectFormat,
          ),
          Expanded(
            child: BlocBuilder<LibraryBrowseBloc, ApiState<List<Book>>>(
              builder: (context, state) {
                if (state is InitialState<List<Book>> ||
                    state is LoadState<List<Book>>) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: MyColors.primaryOrange,
                    ),
                  );
                }
                if (state is FailedState<List<Book>>) {
                  return Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.w),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.wifi_off_rounded,
                            color: palette.muted,
                            size: 36.r,
                          ),
                          SizedBox(height: 10.h),
                          Text(
                            state.message ??
                                'Impossible de charger la librairie.',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.roboto(
                              color: palette.muted,
                              fontSize: 13.sp,
                            ),
                          ),
                          SizedBox(height: 12.h),
                          OutlinedButton(
                            onPressed: () {
                              context.read<LibraryBrowseBloc>().add(
                                FetchLibraryBooksEvent(
                                  format: _selectedFormat,
                                ),
                              );
                            },
                            child: const Text('Réessayer'),
                          ),
                        ],
                      ),
                    ),
                  );
                }
                final books = state is SuccessState<List<Book>>
                    ? state.data
                    : const <Book>[];
                if (books.isEmpty) {
                  final hasQuery = _controller.text.trim().isNotEmpty;
                  return Center(
                    child: Text(
                      hasQuery
                          ? 'Aucun ouvrage trouvé.'
                          : 'Aucun ouvrage disponible.',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.roboto(
                        color: palette.muted,
                        fontSize: 14.sp,
                      ),
                    ),
                  );
                }
                return GridView.builder(
                  padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 16.h),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12.h,
                    crossAxisSpacing: 12.w,
                    childAspectRatio: 0.52,
                  ),
                  itemCount: books.length,
                  itemBuilder: (context, index) {
                    final book = books[index];
                    return BookCard(
                      book: book,
                      onTap: () => _openDetail(context, book),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _FormatFilters extends StatelessWidget {
  const _FormatFilters({
    required this.selectedFormat,
    required this.onChanged,
  });

  final String? selectedFormat;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
      child: Row(
        children: [
          _FormatChip(
            label: 'Tous formats',
            selected: selectedFormat == null,
            onTap: () => onChanged(null),
          ),
          for (final format in BookFormat.values) ...[
            SizedBox(width: 8.w),
            _FormatChip(
              label: format.label,
              selected: selectedFormat == format.apiValue,
              onTap: () => onChanged(format.apiValue),
            ),
          ],
        ],
      ),
    );
  }
}

class _FormatChip extends StatelessWidget {
  const _FormatChip({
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
