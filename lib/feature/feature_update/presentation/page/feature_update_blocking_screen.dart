import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/feature/feature_update/domaine/entities/feature_update.dart';

/// Écran bloquant d'une nouvelle fonctionnalité requise.
class FeatureUpdateBlockingScreen extends StatelessWidget {
  const FeatureUpdateBlockingScreen({
    super.key,
    required this.update,
    required this.onAction,
  });

  final FeatureUpdate update;
  final VoidCallback onAction;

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
                    Icons.new_releases_rounded,
                    size: 64.sp,
                    color: MyColors.primaryOrange,
                  ),
                  SizedBox(height: 24.h),
                  Text(
                    update.title,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: palette.text,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    update.description,
                    textAlign: TextAlign.center,
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(color: palette.muted),
                  ),
                  SizedBox(height: 32.h),
                  FilledButton(
                    onPressed: onAction,
                    child: const Text('Continuer'),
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
class FeatureUpdateBlockingRoute extends PageRoute<void> {
  FeatureUpdateBlockingRoute({required this.update, required this.onAction});

  final FeatureUpdate update;
  final VoidCallback onAction;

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
    return FeatureUpdateBlockingScreen(update: update, onAction: onAction);
  }
}
