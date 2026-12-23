import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/feature/app_version/domaine/entities/app_version.dart';

/// Dialogue dismissible informant d'une mise à jour facultative disponible.
class AppVersionOptionalDialog extends StatelessWidget {
  const AppVersionOptionalDialog({
    super.key,
    required this.version,
    required this.onLater,
    required this.onUpdate,
  });

  final AppVersion version;
  final VoidCallback onLater;
  final VoidCallback onUpdate;

  static const String titleText = 'Mise à jour disponible';
  static const String laterText = 'Plus tard';
  static const String updateText = 'Mettre à jour';

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return AlertDialog(
      backgroundColor: palette.surface,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22.r)),
      icon: Icon(
        Icons.system_update_rounded,
        color: MyColors.primaryOrange,
        size: 38.r,
      ),
      title: Text(
        titleText,
        textAlign: TextAlign.center,
        style: GoogleFonts.roboto(
          color: palette.text,
          fontSize: 19.sp,
          fontWeight: FontWeight.w800,
        ),
      ),
      content: Text(
        'La version $version de l\'application est disponible. '
        'Mettez-la à jour pour profiter des dernières améliorations.',
        textAlign: TextAlign.center,
        style: GoogleFonts.roboto(
          color: palette.muted,
          fontSize: 13.sp,
          height: 1.45,
        ),
      ),
      actionsAlignment: MainAxisAlignment.center,
      actions: [
        TextButton(
          onPressed: onLater,
          style: TextButton.styleFrom(
            foregroundColor: palette.muted,
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
          ),
          child: const Text(laterText),
        ),
        FilledButton(
          onPressed: onUpdate,
          style: FilledButton.styleFrom(
            backgroundColor: MyColors.primaryOrange,
            foregroundColor: MyColors.primaryBlack,
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
          ),
          child: const Text(updateText),
        ),
      ],
    );
  }
}
