import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/feature/contents/presentation/page/content_search_screen.dart';
import 'package:lpdv_tv/feature/contents/presentation/page/contents_screen.dart';

/// Point d'entrée depuis l'accueil vers le catalogue et la recherche.
class ContentsEntryBar extends StatelessWidget {
  const ContentsEntryBar({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 6.h, 16.w, 8.h),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const ContentSearchScreen(),
                  ),
                );
              },
              child: Container(
                height: 40.h,
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                decoration: BoxDecoration(
                  color: palette.surface,
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(color: palette.border),
                ),
                child: Row(
                  children: [
                    Icon(Icons.search_rounded, color: palette.muted, size: 18.r),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: Text(
                        'Rechercher un contenu...',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.roboto(
                          color: palette.muted,
                          fontSize: 12.sp,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(width: 10.w),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const ContentsScreen(),
                ),
              );
            },
            child: Container(
              height: 40.h,
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: MyColors.primaryOrange,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Text(
                'Contenus',
                style: GoogleFonts.roboto(
                  color: MyColors.primaryBlack,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
