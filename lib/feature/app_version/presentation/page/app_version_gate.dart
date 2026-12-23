import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:lpdv_tv/feature/app_version/presentation/bloc/app_version_bloc.dart';
import 'package:lpdv_tv/feature/app_version/presentation/bloc/app_version_event.dart';
import 'package:lpdv_tv/feature/app_version/presentation/bloc/app_version_state.dart';

import 'app_version_blocking_screen.dart';
import 'app_version_optional_dialog.dart';

enum _OptionalUpdateChoice { later, update }

/// Affiche les écrans de mise à jour au-dessus de toute l'app selon la
/// politique distante : blocage obligatoire ou dialogue facultatif.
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
  bool _optionalDialogOpen = false;

  void _onStateChanged(AppVersionState state) {
    if (state is AppVersionOutdated) {
      _closeOptionalDialog();
      _showBlocking();
    } else if (state is AppVersionOptionalUpdate) {
      _removeBlockingRoute();
      _showOptionalDialog(state);
    } else {
      _removeBlockingRoute();
      _closeOptionalDialog();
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

  Future<void> _showOptionalDialog(AppVersionOptionalUpdate state) async {
    if (_optionalDialogOpen) return;
    final navigator = widget.navigatorKey.currentState;
    if (navigator == null) return;

    _optionalDialogOpen = true;
    final choice = await showDialog<_OptionalUpdateChoice>(
      context: navigator.context,
      barrierDismissible: true,
      builder: (dialogContext) => AppVersionOptionalDialog(
        version: state.latestVersion,
        onLater: () =>
            Navigator.of(dialogContext).pop(_OptionalUpdateChoice.later),
        onUpdate: () =>
            Navigator.of(dialogContext).pop(_OptionalUpdateChoice.update),
      ),
    );
    _optionalDialogOpen = false;
    if (!mounted) return;
    if (widget.bloc.state is! AppVersionOptionalUpdate) return;

    if (choice == _OptionalUpdateChoice.update) {
      widget.bloc.add(const AppVersionUpdatePressed());
    } else {
      widget.bloc.add(const AppVersionDismissed());
    }
  }

  void _closeOptionalDialog() {
    if (!_optionalDialogOpen) return;
    final navigator = widget.navigatorKey.currentState;
    if (navigator != null && navigator.canPop()) {
      navigator.pop();
    }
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
