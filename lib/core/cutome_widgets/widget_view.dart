import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:sliver_tools/sliver_tools.dart';

/// AppBar personnalisée avec bouton retour et icônes d'actions
// class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
//   const CustomAppBar({
//     super.key,
//     this.onBackPressed,
//     this.onSearchPressed,
//     this.onNotificationPressed,
//     this.onHelpPressed,
//     this.onProfilePressed,
//     this.showNotificationBadge = false,
//   });
//   final VoidCallback? onBackPressed;
//   final VoidCallback? onSearchPressed;
//   final VoidCallback? onNotificationPressed;
//   final VoidCallback? onHelpPressed;
//   final VoidCallback? onProfilePressed;
//   final bool showNotificationBadge;

//   @override
//   Widget build(BuildContext context) {
//     return AppBar(
//       elevation: 0,
//       leading: CustomLeading(
//         onBackPressed: onBackPressed,
//       ),
//     );
//   }

//   @override
//   Size get preferredSize => const Size.fromHeight(kToolbarHeight);
// }

/// Widget personnalisé pour afficher une vue avec un arrière-plan du home
class HomeScaffoldOverView extends StatefulWidget {
  const HomeScaffoldOverView({
    super.key,
    required this.sliverList,
    this.showBackground = true,
  });

  final List<Widget> sliverList;
  final bool showBackground;

  @override
  State<HomeScaffoldOverView> createState() => _HomeScaffoldOverViewState();
}

class _HomeScaffoldOverViewState extends State<HomeScaffoldOverView> {
  final ScrollController controller = ScrollController();

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return CustomScrollView(
      slivers: [
        SliverStack(
          children: [
            // if (widget.showBackground)
            SliverToBoxAdapter(
              child: Container(
                height: 1.sh,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      MyColors.primaryBlack,
                      MyColors.primaryBlack,
                      palette.muted,
                      palette.muted.withValues(alpha: 0.5),
                      palette.border.withValues(alpha: 0.3),
                      palette.canvas,
                      palette.canvas,
                    ],
                    stops: const [
                      0.0, // noir pur
                      0.35, // noir jusqu'à 35%
                      0.42, // transition douce vers gris
                      0.47, // milieu du gris
                      0.52, // fin du gris
                      0.58, // blanc commence
                      1.0, // blanc pur
                    ],
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              sliver: SliverMainAxisGroup(
                slivers: [...widget.sliverList.map((e) => e)],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Widget personnalisé pour afficher un indicateur de rafraîchissement
class CustomRefreshIndicator extends StatelessWidget {
  const CustomRefreshIndicator({
    super.key,
    required this.onRefresh,
    required this.child,
    this.color = Colors.blue,
    this.icon = Icons.refresh,
  });
  final Future<void> Function() onRefresh;
  final Widget child;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return RefreshIndicator(
      color: color,
      backgroundColor: palette.surface,
      displacement: 40,
      strokeWidth: 3,
      onRefresh: onRefresh,
      child: child,
    );
  }
}

/// Widget personnalisé pour afficher un texte avec une icône dans un conteneur
//ignore: must_be_immutable
class CustomeCardWithTextAndIcon extends StatelessWidget {
  CustomeCardWithTextAndIcon({
    super.key,
    required this.text,
    this.textColor,
    required this.backgroundColor,
    this.borderColor,
    this.icon,
    this.iconColor,
    this.withIcon = true,
    this.style,
    this.padding,
    this.borderRadius,
  });

  final String text;
  late Color? textColor;
  final Color backgroundColor;
  final BoxBorder? borderColor;
  final IconData? icon;
  final Color? iconColor;
  final bool withIcon;
  final TextStyle? style;
  final EdgeInsetsGeometry? padding;
  final BorderRadiusGeometry? borderRadius;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return Container(
      padding: padding ?? EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: backgroundColor,
        border: borderColor ?? Border.all(color: backgroundColor),
        borderRadius: borderRadius ?? BorderRadius.circular(12.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (withIcon) ...[
            Icon(icon, color: iconColor ?? Colors.amber),
            SizedBox(width: 4.w),
          ],
          Text(
            text,
            style:
                style ??
                GoogleFonts.roboto(
                  color: textColor ?? palette.text,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                ),
          ),
        ],
      ),
    );
  }
}

/// --------------------------- PRIMAIRE BUTTON ---------------------------
/// -----------------------------------------------------------------------
/// -----------------------------------------------------------------------
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.isLoading = false,
    this.backgroundColor,
    this.colorText,
    this.borderSideColor,
    this.borderRadius = 9,
    this.fontWeight = FontWeight.w600,
    this.fontSize = 14,
    this.letterSpacing = 0.5,
    this.customIcon,
    this.iconColor = Colors.transparent,
  });
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isLoading;
  final Color? backgroundColor;
  final Color? colorText;
  final Color? borderSideColor;
  final double borderRadius;
  final FontWeight fontWeight;
  final double fontSize;
  final double? letterSpacing;
  final Widget? customIcon;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    // Désactivé ou en chargement : fond et libellé neutres (décision du
    // 2026-10-08), cf. docs/design-system/roadmap.md.
    final isDisabled = isLoading || onPressed == null;
    return SizedBox(
      width: double.infinity,
      height: 40.h,
      child: ElevatedButton(
        onPressed: isDisabled ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? MyColors.primaryOrange,
          foregroundColor: MyColors.primaryBlack,
          disabledBackgroundColor: MyColors.primaryOrange.withValues(
            alpha: 0.5,
          ),
          disabledForegroundColor: palette.muted,
          overlayColor: MyColors.primaryBlack.withValues(alpha: 0.12),
          shape: RoundedRectangleBorder(
            side: BorderSide(color: borderSideColor ?? Colors.transparent),
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          elevation: 0,
        ),
        child: isLoading
            ? SizedBox(
                width: 20.w,
                height: 20.w,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    MyColors.primaryWhite,
                  ),
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: 20, color: iconColor),
                    SizedBox(width: 8.w),
                  ],
                  if (customIcon != null) ...[
                    customIcon!,
                    SizedBox(width: 8.w),
                  ],
                  // Réduit le libellé seulement s'il ne tient pas (taille de
                  // texte système agrandie), au lieu de déborder.
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        label,
                        style: GoogleFonts.roboto(
                          color:
                              colorText ??
                              (isDisabled
                                  ? palette.muted
                                  : MyColors.primaryBlack),
                          fontWeight: fontWeight,
                          letterSpacing: letterSpacing,
                          fontSize: fontSize.sp,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
