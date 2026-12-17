import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';

/// Écran affiché le temps de résoudre la session stockée au démarrage.
class SessionLoadingScreen extends StatelessWidget {
  const SessionLoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.primaryBlue,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'LPDV TV',
              style: GoogleFonts.roboto(
                color: MyColors.primaryOrange,
                fontSize: 32.sp,
                fontWeight: FontWeight.w800,
              ),
            ),
            SizedBox(height: 24.h),
            const CircularProgressIndicator(color: MyColors.primaryOrange),
          ],
        ),
      ),
    );
  }
}
