import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';

/// Notifications légères de l'application (snackbars).
class AppAlert {
  const AppAlert._();

  static void showSuccess(
    BuildContext context,
    String message, {
    IconData? iconRight,
    String? imageIcon,
    Duration duration = const Duration(seconds: 3),
    bool showOnTop = false,
    EdgeInsetsGeometry? margin,
  }) {
    _showAppSnackBar(
      context,
      message: message,
      backgroundColor: MyColors.success,
      icon: Icons.check_circle,
      iconRight: iconRight,
      duration: duration,
      showOnTop: showOnTop,
      margin: margin,
    );
  }

  static void showError(
    BuildContext context,
    String message, {
    IconData? iconRight,
    String? imageIcon,
    Duration duration = const Duration(seconds: 3),
    bool showOnTop = false,
    EdgeInsetsGeometry? margin,
  }) {
    _showAppSnackBar(
      context,
      message: message,
      backgroundColor: MyColors.primaryRed,
      icon: Icons.error,
      iconRight: iconRight,
      duration: duration,
      showOnTop: showOnTop,
      margin: margin,
    );
  }

  static void showInfo(
    BuildContext context,
    String message, {
    IconData? iconRight,
    String? imageIcon,
    Duration duration = const Duration(seconds: 3),
    bool showOnTop = false,
    EdgeInsetsGeometry? margin,
  }) {
    _showAppSnackBar(
      context,
      message: message,
      backgroundColor: MyColors.info,
      icon: Icons.info,
      iconRight: iconRight,
      duration: duration,
      showOnTop: showOnTop,
      margin: margin,
    );
  }

  static void showWarning(
    BuildContext context,
    String message, {
    IconData? iconRight,
    String? imageIcon,
    Duration duration = const Duration(seconds: 3),
    bool showOnTop = false,
    EdgeInsetsGeometry? margin,
  }) {
    _showAppSnackBar(
      context,
      message: message,
      backgroundColor: MyColors.warning,
      icon: Icons.warning,
      iconRight: iconRight,
      duration: duration,
      showOnTop: showOnTop,
      margin: margin,
    );
  }

  /// Variante conservée pour les écrans en bottom sheet : même snackbar.
  static void showErrorOnSheetBotton(
    BuildContext context,
    String message, {
    IconData? iconRight,
    IconData? icon,
    String? imageIcon,
    Duration duration = const Duration(seconds: 3),
    bool showOnTop = false,
    EdgeInsetsGeometry? margin,
  }) {
    showError(
      context,
      message,
      iconRight: iconRight,
      duration: duration,
      showOnTop: showOnTop,
      margin: margin,
    );
  }

  /// Variante conservée pour les écrans en bottom sheet : même snackbar.
  static void showSuccessOnSheetBotton(
    BuildContext context,
    String message, {
    IconData? iconRight,
    IconData? icon,
    String? imageIcon,
    Duration duration = const Duration(seconds: 3),
    bool showOnTop = false,
    EdgeInsetsGeometry? margin,
  }) {
    showSuccess(
      context,
      message,
      iconRight: iconRight,
      duration: duration,
      showOnTop: showOnTop,
      margin: margin,
    );
  }

  static void _showAppSnackBar(
    BuildContext context, {
    required String message,
    IconData? icon,
    IconData? iconRight,
    Color? backgroundColor,
    Duration duration = const Duration(seconds: 3),
    bool showOnTop = false,
    EdgeInsetsGeometry? margin,
  }) {
    final messenger = ScaffoldMessenger.maybeOf(context);
    if (messenger == null) {
      return;
    }

    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 3.h),
          margin: margin,
          behavior: showOnTop
              ? SnackBarBehavior.fixed
              : SnackBarBehavior.floating,
          backgroundColor: backgroundColor ?? MyColors.info,
          duration: duration,
          content: Row(
            children: [
              if (icon != null) ...[
                Icon(icon, color: MyColors.primaryWhite),
                SizedBox(width: 10.w),
              ],
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 3.h),
                  child: Text(
                    message,
                    style: GoogleFonts.roboto(
                      color: MyColors.primaryWhite,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              if (iconRight != null) ...[
                IconButton(
                  onPressed: messenger.hideCurrentSnackBar,
                  icon: Icon(iconRight, color: MyColors.primaryWhite),
                ),
              ],
            ],
          ),
        ),
      );
  }
}
