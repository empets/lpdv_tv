import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';

/// Écran bloquant d'une version d'application obsolète.
class AppVersionBlockingScreen extends StatelessWidget {
  const AppVersionBlockingScreen({super.key, required this.onUpdate});

  final VoidCallback onUpdate;

  static const String titleText = 'Mise à jour requise';
  static const String messageText =
      'Cette version de l\'application n\'est plus prise en charge. '
      'Mettez-la à jour pour continuer.';
  static const String buttonText = 'Mettre à jour';

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.system_update_rounded,
                    size: 64.sp,
                    color: MyColors.primaryOrange,
                  ),
                  SizedBox(height: 24.h),
                  Text(
                    titleText,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: palette.text,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    messageText,
                    textAlign: TextAlign.center,
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(color: palette.muted),
                  ),
                  SizedBox(height: 32.h),
                  FilledButton(
                    onPressed: onUpdate,
                    child: const Text(buttonText),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Route opaque plein écran sans transition, retirée programmatiquement.
class AppVersionBlockingRoute extends PageRoute<void> {
  AppVersionBlockingRoute({required this.onUpdate});

  final VoidCallback onUpdate;

  @override
  Color? get barrierColor => null;

  @override
  bool get barrierDismissible => false;

  @override
  String? get barrierLabel => null;

  @override
  bool get opaque => true;

  @override
  bool get maintainState => true;

  @override
  Duration get transitionDuration => Duration.zero;

  @override
  Duration get reverseTransitionDuration => Duration.zero;

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) {
    return AppVersionBlockingScreen(onUpdate: onUpdate);
  }
}
