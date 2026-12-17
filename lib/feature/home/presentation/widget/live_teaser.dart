import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:lpdv_tv/core/app_color/app_color.dart';

/// Teaser du direct sur l'écran d'accueil.
///
/// Affiche le contenu du direct quand [isLive] est vrai, sinon un état grisé
/// et non interactif indiquant qu'aucun direct n'est en cours.
class LiveTeaser extends StatelessWidget {
  const LiveTeaser({super.key, required this.isLive});

  final bool isLive;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    if (!isLive) {
      return Padding(
        padding: EdgeInsets.fromLTRB(12.w, 20.h, 12.w, 0),
        child: Container(
          padding: EdgeInsets.all(14.w),
          decoration: BoxDecoration(
            color: palette.surface,
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(color: palette.border),
          ),
          child: Row(
            children: [
              Container(
                width: 40.r,
                height: 40.r,
                decoration: BoxDecoration(
                  color: palette.muted.withValues(alpha: 0.18),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.play_arrow_rounded,
                  color: palette.muted,
                  size: 28.r,
                ),
              ),
              SizedBox(width: 14.w),
              Expanded(
                child: Text(
                  'Aucun direct en cours',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.roboto(
                    color: palette.muted,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.fromLTRB(12.w, 20.h, 12.w, 0),
      child: Container(
        padding: EdgeInsets.all(14.w),
        decoration: BoxDecoration(
          color: palette.surface,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          children: [
            Container(
                  width: 40.r,
                  height: 40.r,
                  decoration: const BoxDecoration(
                    color: MyColors.primaryRed,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.play_arrow_rounded,
                    color: MyColors.primaryWhite,
                    size: 28.r,
                  ),
                )
                .animate(onPlay: (c) => c.repeat(reverse: true))
                .scaleXY(begin: 1, end: 1.08, duration: 900.ms),
            SizedBox(width: 14.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 6.r,
                        height: 6.r,
                        decoration: const BoxDecoration(
                          color: MyColors.primaryRed,
                          shape: BoxShape.circle,
                        ),
                      ),
                      SizedBox(width: 6.w),
                      Text(
                        'EN DIRECT',
                        style: GoogleFonts.roboto(
                          color: MyColors.primaryRed,
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    'Culte du Dimanche Matin',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.roboto(
                      color: palette.text,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Row(
                    children: [
                      Icon(
                        Icons.groups_rounded,
                        size: 13.r,
                        color: palette.muted,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        '3 241 spectateurs',
                        style: GoogleFonts.roboto(
                          color: palette.muted,
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: palette.muted),
          ],
        ),
      ),
    ).animate(delay: 250.ms).fadeIn(duration: 500.ms);
  }
}
