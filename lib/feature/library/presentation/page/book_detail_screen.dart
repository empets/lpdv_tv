import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lpdv_tv/feature/auth/presentation/page/parametres_screen.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:lpdv_tv/core/alerte/app_alert.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/cutome_widgets/shimmer_skeleton.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/library/domaine/entities/book.dart';
import 'package:lpdv_tv/feature/library/domaine/entities/signed_download.dart';
import 'package:lpdv_tv/feature/library/domaine/usecase/get_book_download_usecase.dart';
import 'package:lpdv_tv/feature/library/domaine/usecase/get_book_usecase.dart';
import 'package:lpdv_tv/feature/library/presentation/bloc/book_detail_bloc.dart';
import 'package:lpdv_tv/feature/library/presentation/bloc/book_download_bloc.dart';
import 'package:lpdv_tv/gen/assets.gen.dart';

/// Écran de détail d'un ouvrage de la librairie.
class BookDetailScreen extends StatelessWidget {
  const BookDetailScreen({super.key, required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    final idOrSlug = book.slug.trim().isNotEmpty ? book.slug : book.id;
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
              BookDetailBloc(getBookUsecase: getIt<GetBookUsecase>())
                ..add(FetchBookDetailEvent(idOrSlug)),
        ),
        BlocProvider(
          create: (_) => BookDownloadBloc(
            getBookDownloadUsecase: getIt<GetBookDownloadUsecase>(),
          ),
        ),
      ],
      child: Scaffold(
        backgroundColor: MyPalette.of(context).canvas,
        appBar: AppBar(
          backgroundColor: MyPalette.of(context).canvas,
          leading: AppBackNavigator(),
        ),
        body: SafeArea(
          child: BlocListener<BookDownloadBloc, ApiState<SignedDownload>>(
            listener: (context, state) async {
              if (state is FailedState<SignedDownload>) {
                AppAlert.showError(
                  context,
                  state.message ?? 'Téléchargement indisponible.',
                  showOnTop: true,
                );
              } else if (state is SuccessState<SignedDownload>) {
                final url = state.data.url.trim();
                if (url.isEmpty) {
                  AppAlert.showError(
                    context,
                    'Lien de téléchargement invalide.',
                    showOnTop: true,
                  );
                  context.read<BookDownloadBloc>().add(
                    const ResetBookDownloadEvent(),
                  );
                  return;
                }
                final launched = await launchUrl(
                  Uri.parse(url),
                  mode: LaunchMode.externalApplication,
                );
                if (!context.mounted) return;
                if (!launched) {
                  AppAlert.showError(
                    context,
                    "Impossible d'ouvrir le lien de téléchargement.",
                    showOnTop: true,
                  );
                }
                context.read<BookDownloadBloc>().add(
                  const ResetBookDownloadEvent(),
                );
              }
            },
            child: BlocListener<BookDetailBloc, ApiState<Book>>(
              listener: (context, state) {
                if (state is FailedState<Book>) {
                  AppAlert.showError(
                    context,
                    state.message ?? 'Ouvrage introuvable.',
                    showOnTop: true,
                  );
                }
              },
              child: BlocBuilder<BookDetailBloc, ApiState<Book>>(
                builder: (context, detailState) {
                  final detailedBook = detailState is SuccessState<Book>
                      ? detailState.data
                      : book;
                  return _BookDetailBody(
                    book: detailedBook,
                    isLoadingDetail: detailState is LoadState<Book>,
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BookDetailShimmer extends StatelessWidget {
  const _BookDetailShimmer();

  @override
  Widget build(BuildContext context) {
    return ShimmerSkeleton(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ShimmerBlock(width: 90.w, height: 10.h, borderRadius: 5.r),
          SizedBox(height: 12.h),
          ShimmerBlock(width: double.infinity, height: 11.h, borderRadius: 6.r),
          SizedBox(height: 8.h),
          ShimmerBlock(width: double.infinity, height: 11.h, borderRadius: 6.r),
          SizedBox(height: 8.h),
          ShimmerBlock(width: 0.68.sw, height: 11.h, borderRadius: 6.r),
          SizedBox(height: 24.h),
          Row(
            children: [
              Expanded(
                child: ShimmerBlock(height: 44.h, borderRadius: 14.r),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: ShimmerBlock(height: 44.h, borderRadius: 14.r),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BookDetailBody extends StatelessWidget {
  const _BookDetailBody({required this.book, required this.isLoadingDetail});

  final Book book;
  final bool isLoadingDetail;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return Stack(
      children: [
        SingleChildScrollView(
          padding: EdgeInsets.only(bottom: 32.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildCover(palette),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 14.h),
                    _buildChips(palette),
                    SizedBox(height: 14.h),
                    Text(
                      book.title,
                      style: GoogleFonts.roboto(
                        color: palette.text,
                        fontSize: 22.sp,
                        fontWeight: FontWeight.w800,
                        height: 1.25,
                      ),
                    ),
                    if (book.author != null &&
                        book.author!.name.trim().isNotEmpty) ...[
                      SizedBox(height: 14.h),
                      _buildAuthor(palette),
                    ],
                    SizedBox(height: 12.h),
                    _buildMeta(palette),
                    if (isLoadingDetail) ...[
                      SizedBox(height: 20.h),
                      const _BookDetailShimmer(),
                    ] else ...[
                      if ((book.description ?? '').trim().isNotEmpty) ...[
                        SizedBox(height: 20.h),
                        Container(height: 1, color: palette.border),
                        SizedBox(height: 18.h),
                        Text(
                          'À PROPOS',
                          style: GoogleFonts.roboto(
                            color: palette.muted,
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.0,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          book.description!.trim(),
                          style: GoogleFonts.roboto(
                            color: palette.text,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            height: 1.55,
                          ),
                        ),
                      ],
                      if (book.hasSample == true || book.hasFile == true) ...[
                        SizedBox(height: 24.h),
                        if (book.hasSample == true) ...[
                          _DownloadButton(
                            label: "Télécharger l'extrait",
                            icon: Icons.download_rounded,
                            kind: 'sample',
                            bookId: book.id,
                          ),
                          SizedBox(height: 10.h),
                        ],
                        if (book.hasFile == true)
                          _DownloadButton(
                            label: book.isFree == true
                                ? 'Télécharger gratuitement'
                                : 'Télécharger le livre',
                            icon: Icons.file_download_outlined,
                            kind: 'file',
                            bookId: book.id,
                            primary: true,
                          ),
                      ],
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
        // Positioned(
        //   top: 9.h,
        //   left: 16.w,
        //   child: Material(
        //     color: Colors.black.withValues(alpha: 0.35),
        //     shape: const CircleBorder(),
        //     clipBehavior: Clip.antiAlias,
        //     child: InkWell(
        //       onTap: () => Navigator.of(context).pop(),
        //       child: Padding(
        //         padding: EdgeInsets.all(10.w),
        //         child: Icon(
        //           Icons.arrow_back_rounded,
        //           color: MyColors.primaryWhite,
        //           size: 20.sp,
        //         ),
        //       ),
        //     ),
        //   ),
        // ),
      ],
    );
  }

  Widget _buildCover(MyPalette palette) {
    final fallback = Image.asset(
      assets.images.iconHome.image2.path,
      fit: BoxFit.cover,
    );
    final url = book.coverUrl;
    final image = (url == null || url.trim().isEmpty)
        ? fallback
        : Image.network(
            url,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, progress) =>
                progress == null ? child : const ShimmerImagePlaceholder(),
            errorBuilder: (context, error, stackTrace) => fallback,
          );

    return SizedBox(
      height: 0.36.sh,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          image,
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  palette.canvas.withValues(alpha: 0.85),
                  palette.canvas,
                ],
                stops: const [0.4, 0.85, 1.0],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChips(MyPalette palette) {
    final chips = <Widget>[
      _InfoChip(
        label: _formatLabel(book.format),
        background: MyColors.primaryOrange.withValues(alpha: 0.15),
        foreground: MyColors.primaryOrange,
      ),
      if (book.isFree == true)
        _InfoChip(
          label: 'Gratuit',
          background: MyColors.success.withValues(alpha: 0.15),
          foreground: MyColors.success,
        )
      else if ((book.priceCents ?? 0) > 0)
        _InfoChip(
          label: _priceLabel(book.priceCents!, book.currency),
          background: palette.isDark
              ? palette.surfaceAlt
              : MyColors.primaryBlue.withValues(alpha: 0.08),
          foreground: palette.isDark ? palette.text : MyColors.secondaryblue,
        ),
      if ((book.category ?? '').trim().isNotEmpty)
        _InfoChip(
          label: book.category!.trim(),
          background: palette.isDark
              ? palette.surfaceAlt
              : MyColors.primaryBlue.withValues(alpha: 0.08),
          foreground: palette.isDark ? palette.text : MyColors.secondaryblue,
        ),
    ];
    return Wrap(spacing: 8.w, runSpacing: 6.h, children: chips);
  }

  Widget _buildAuthor(MyPalette palette) {
    final author = book.author!;
    final name = author.name.trim();
    return Row(
      children: [
        Container(
          width: 38.w,
          height: 38.w,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: MyColors.primaryOrange.withValues(alpha: 0.18),
            shape: BoxShape.circle,
          ),
          child: Text(
            _initials(name),
            style: GoogleFonts.roboto(
              color: MyColors.primaryOrange,
              fontSize: 12.sp,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: Text(
            name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.roboto(
              color: palette.text,
              fontSize: 13.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMeta(MyPalette palette) {
    final items = <Widget>[];
    if (book.downloadsCount != null) {
      items.add(
        _MetaItem(
          icon: Icons.download_outlined,
          label: '${book.downloadsCount} téléchargements',
          palette: palette,
        ),
      );
    }
    if (items.isEmpty) return const SizedBox.shrink();
    return Wrap(spacing: 16.w, runSpacing: 6.h, children: items);
  }

  String _formatLabel(String value) {
    switch (value.trim().toLowerCase()) {
      case 'ebook':
        return 'E-book';
      case 'audio':
        return 'Audio';
      case 'papier':
        return 'Papier';
      default:
        return value.trim().isEmpty ? 'Livre' : value.trim();
    }
  }

  String _priceLabel(double cents, String? currency) {
    final amount = cents / 100;
    final formatted = amount == amount.roundToDouble()
        ? amount.toStringAsFixed(0)
        : amount.toStringAsFixed(2);
    final code = (currency ?? '').trim();
    return code.isEmpty ? formatted : '$formatted $code';
  }

  String _initials(String name) {
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((e) => e.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }
}

class _DownloadButton extends StatelessWidget {
  const _DownloadButton({
    required this.label,
    required this.icon,
    required this.kind,
    required this.bookId,
    this.primary = false,
  });

  final String label;
  final IconData icon;
  final String kind;
  final String bookId;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return BlocBuilder<BookDownloadBloc, ApiState<SignedDownload>>(
      builder: (context, state) {
        final loading = state is LoadState<SignedDownload>;
        final onTap = loading
            ? null
            : () => context.read<BookDownloadBloc>().add(
                RequestBookDownloadEvent(bookId, kind: kind),
              );
        if (primary) {
          return SizedBox(
            width: double.infinity,
            height: 50.h,
            child: FilledButton.icon(
              onPressed: onTap,
              style: FilledButton.styleFrom(
                backgroundColor: MyColors.primaryOrange,
                foregroundColor: MyColors.primaryBlack,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14.r),
                ),
                textStyle: GoogleFonts.roboto(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              icon: loading
                  ? SizedBox(
                      width: 18.sp,
                      height: 18.sp,
                      child: const CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation(
                          MyColors.primaryBlack,
                        ),
                      ),
                    )
                  : Icon(icon, size: 20.sp),
              label: Text(label),
            ),
          );
        }
        return SizedBox(
          width: double.infinity,
          height: 50.h,
          child: OutlinedButton.icon(
            onPressed: onTap,
            style: OutlinedButton.styleFrom(
              backgroundColor: palette.surface,
              foregroundColor: palette.text,
              side: BorderSide(color: palette.border),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14.r),
              ),
              textStyle: GoogleFonts.roboto(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            icon: loading
                ? SizedBox(
                    width: 18.sp,
                    height: 18.sp,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation(
                        MyColors.primaryOrange,
                      ),
                    ),
                  )
                : Icon(icon, size: 20.sp),
            label: Text(label),
          ),
        );
      },
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({
    required this.label,
    required this.background,
    required this.foreground,
  });

  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        label,
        style: GoogleFonts.roboto(
          color: foreground,
          fontSize: 10.sp,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _MetaItem extends StatelessWidget {
  const _MetaItem({
    required this.icon,
    required this.label,
    required this.palette,
  });

  final IconData icon;
  final String label;
  final MyPalette palette;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: palette.muted, size: 14.sp),
        SizedBox(width: 5.w),
        Text(
          label,
          style: GoogleFonts.roboto(
            color: palette.muted,
            fontSize: 11.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
