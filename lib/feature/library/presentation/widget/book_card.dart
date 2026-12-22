import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/feature/library/domaine/entities/book.dart';
import 'package:lpdv_tv/feature/library/domaine/entities/book_filters.dart';

String bookFormatLabel(Book book) {
  final label = BookFormat.fromApiValue(book.format)?.label;
  if (label != null) return label;
  final raw = book.format.trim();
  return raw.isEmpty ? 'Livre' : raw;
}

String bookPriceLabel(Book book) {
  if (book.isFree == true) return 'Gratuit';
  final cents = book.priceCents ?? 0;
  if (cents <= 0) return '';
  final amount = cents / 100;
  final isWhole = amount == amount.roundToDouble();
  final value = isWhole
      ? amount.round().toString()
      : amount.toStringAsFixed(2);
  final parts = value.split('.');
  final grouped = parts.first.replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (match) => ' ',
  );
  final formatted = parts.length > 1 ? '$grouped.${parts[1]}' : grouped;
  final currency = (book.currency ?? '').trim();
  return currency.isEmpty ? formatted : '$formatted $currency';
}

/// Carte d'ouvrage de la librairie (couverture 3/4, badge format, titre, prix).
class BookCard extends StatelessWidget {
  const BookCard({super.key, required this.book, this.onTap});

  final Book book;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    final authorName = book.author?.name.trim() ?? '';
    final priceLabel = bookPriceLabel(book);
    return Material(
      color: palette.surface,
      borderRadius: BorderRadius.circular(14.r),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 3 / 4,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  _Cover(url: book.coverUrl),
                  Positioned(
                    top: 8.h,
                    left: 8.w,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 3.h,
                      ),
                      decoration: BoxDecoration(
                        color: MyColors.primaryOrange,
                        borderRadius: BorderRadius.circular(6.r),
                      ),
                      child: Text(
                        bookFormatLabel(book),
                        style: GoogleFonts.roboto(
                          color: MyColors.primaryBlack,
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.fromLTRB(10.w, 8.h, 10.w, 8.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      book.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.roboto(
                        color: palette.text,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w700,
                        height: 1.25,
                      ),
                    ),
                    if (authorName.isNotEmpty) ...[
                      SizedBox(height: 3.h),
                      Text(
                        authorName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.roboto(
                          color: palette.muted,
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                    const Spacer(),
                    if (priceLabel.isNotEmpty)
                      Text(
                        priceLabel,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.roboto(
                          color: MyColors.primaryOrange,
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Cover extends StatelessWidget {
  const _Cover({this.url});

  final String? url;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    final fallback = ColoredBox(
      color: palette.border,
      child: Center(
        child: Icon(
          Icons.menu_book_rounded,
          color: palette.muted,
          size: 36.r,
        ),
      ),
    );
    final value = url?.trim();
    if (value == null || value.isEmpty) return fallback;
    return Image.network(
      value,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, progress) =>
          progress == null ? child : fallback,
      errorBuilder: (context, error, stackTrace) => fallback,
    );
  }
}
