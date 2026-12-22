import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/extention/app_extention.dart';
import 'package:lpdv_tv/feature/home/domaine/entities/respons/content_respons.dart';

/// Carte de contenu du catalogue (vignette, titre, intervenant, durée).
class ContentCard extends StatelessWidget {
  const ContentCard({super.key, required this.content, this.onTap});


  final Content content;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    final durationSeconds = content.durationSeconds ?? 0;
    final intervenantName = content.intervenant?.name.trim() ?? '';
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
              aspectRatio: 16 / 10,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  _Thumbnail(url: content.thumbnailUrl),
                  if (durationSeconds > 0)
                    Positioned(
                      left: 8.w,
                      bottom: 8.h,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 6.w,
                          vertical: 2.h,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.72),
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                        child: Text(
                          formatHoursMinutes(durationSeconds),
                          style: GoogleFonts.roboto(
                            color: Colors.white,
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  Positioned(
                    right: 8.w,
                    bottom: 8.h,
                    child: Container(
                      width: 26.r,
                      height: 26.r,
                      decoration: const BoxDecoration(
                        color: MyColors.primaryOrange,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.play_arrow_rounded,
                        color: MyColors.primaryBlack,
                        size: 18,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(10.w, 8.h, 10.w, 10.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    content.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.roboto(
                      color: palette.text,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w700,
                      height: 1.25,
                    ),
                  ),
                  if (intervenantName.isNotEmpty) ...[
                    SizedBox(height: 4.h),
                    Text(
                      intervenantName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.roboto(
                        color: palette.muted,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Thumbnail extends StatelessWidget {
  const _Thumbnail({this.url});

  final String? url;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    final fallback = ColoredBox(
      color: palette.border,
      child: Center(
        child: Icon(
          Icons.play_circle_outline_rounded,
          color: palette.muted,
          size: 32.r,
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
