import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:lpdv_tv/core/app_color/app_color.dart';

class BibleLoadingView extends StatelessWidget {
  const BibleLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(color: MyColors.primaryOrange),
    );
  }
}

class BibleErrorView extends StatelessWidget {
  const BibleErrorView({
    super.key,
    required this.message,
    required this.onRetry,
    this.fallback = 'Impossible de charger les données.',
  });

  final String? message;
  final VoidCallback onRetry;
  final String fallback;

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
              message ?? fallback,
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

class BibleEmptyView extends StatelessWidget {
  const BibleEmptyView({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: GoogleFonts.roboto(color: palette.muted, fontSize: 14.sp),
        ),
      ),
    );
  }
}
