import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/connexion/connectivity_controller.dart';

/// Écran plein affiché tant que l'accès internet réel est indisponible.
class OfflineScreen extends StatelessWidget {
  const OfflineScreen({super.key});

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
                    Icons.wifi_off_rounded,
                    size: 64.sp,
                    color: MyColors.primaryOrange,
                  ),
                  SizedBox(height: 24.h),
                  Text(
                    'Pas de connexion internet',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: palette.text,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    'Vérifie ta connexion internet et réessaie. '
                    'Cet écran disparaîtra automatiquement dès que tu seras reconnecté.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: palette.muted,
                        ),
                  ),
                  SizedBox(height: 32.h),
                  CircularProgressIndicator(
                    strokeWidth: 2,
                    color: MyColors.primaryOrange,
                    backgroundColor: palette.border,
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    'En attente de la connexion...',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: palette.muted,
                        ),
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
class OfflineScreenRoute extends PageRoute<void> {
  OfflineScreenRoute();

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
    return const OfflineScreen();
  }
}

/// Synchronise la route de l'écran hors ligne avec [ConnectivityController].
class OfflineScreenPresenter {
  OfflineScreenPresenter({
    required GlobalKey<NavigatorState> navigatorKey,
    required ConnectivityController controller,
  })  : _navigatorKey = navigatorKey,
        _controller = controller {
    _controller.addListener(_sync);
    WidgetsBinding.instance.addPostFrameCallback((_) => _sync());
  }

  final GlobalKey<NavigatorState> _navigatorKey;
  final ConnectivityController _controller;
  OfflineScreenRoute? _route;

  void _sync() {
    final navigator = _navigatorKey.currentState;
    if (navigator == null) return;

    final isOffline = _controller.status == ConnectivityStatus.offline;
    if (isOffline && _route == null) {
      final route = OfflineScreenRoute();
      _route = route;
      navigator.push(route);
    } else if (!isOffline && _route != null) {
      final route = _route!;
      _route = null;
      navigator.removeRoute(route);
    }
  }

  void dispose() {
    _controller.removeListener(_sync);
  }
}
