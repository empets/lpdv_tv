import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:lpdv_tv/feature/app_version/presentation/bloc/app_version_bloc.dart';
import 'package:lpdv_tv/feature/app_version/presentation/bloc/app_version_event.dart';
import 'package:lpdv_tv/feature/app_version/presentation/bloc/app_version_state.dart';

import 'app_version_blocking_screen.dart';

/// Affiche l'écran de mise à jour au-dessus de toute l'app tant que la
/// version installée est obsolète.
class AppVersionGate extends StatefulWidget {
  const AppVersionGate({
    super.key,
    required this.bloc,
    required this.navigatorKey,
    required this.child,
  });

  final AppVersionBloc bloc;
  final GlobalKey<NavigatorState> navigatorKey;
  final Widget child;

  @override
  State<AppVersionGate> createState() => _AppVersionGateState();
}

class _AppVersionGateState extends State<AppVersionGate> {
  AppVersionBlockingRoute? _blockingRoute;

  void _onStateChanged(AppVersionState state) {
    if (state is AppVersionOutdated) {
      _showBlocking();
    } else {
      _removeBlockingRoute();
    }
  }

  void _showBlocking() {
    if (_blockingRoute != null) return;
    final navigator = widget.navigatorKey.currentState;
    if (navigator == null) return;

    final route = AppVersionBlockingRoute(
      onUpdate: () => widget.bloc.add(const AppVersionUpdatePressed()),
    );
    _blockingRoute = route;
    navigator.push(route);
  }

  void _removeBlockingRoute() {
    final route = _blockingRoute;
    if (route == null) return;
    _blockingRoute = null;

    final navigator = widget.navigatorKey.currentState;
    if (navigator == null) return;
    if (route.isActive) navigator.removeRoute(route);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: widget.bloc,
      child: BlocListener<AppVersionBloc, AppVersionState>(
        listener: (context, state) => _onStateChanged(state),
        child: widget.child,
      ),
    );
  }
}
