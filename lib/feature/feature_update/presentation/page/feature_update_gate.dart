import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:lpdv_tv/feature/feature_update/domaine/entities/feature_update.dart';
import 'package:lpdv_tv/feature/feature_update/presentation/bloc/feature_update_bloc.dart';
import 'package:lpdv_tv/feature/feature_update/presentation/bloc/feature_update_event.dart';
import 'package:lpdv_tv/feature/feature_update/presentation/bloc/feature_update_state.dart';

import 'feature_update_blocking_screen.dart';
import 'feature_update_optional_dialog.dart';

/// Affiche au-dessus de toute l'app l'annonce portée par [bloc].
class FeatureUpdateGate extends StatefulWidget {
  const FeatureUpdateGate({
    super.key,
    required this.bloc,
    required this.navigatorKey,
    required this.child,
  });

  final FeatureUpdateBloc bloc;
  final GlobalKey<NavigatorState> navigatorKey;
  final Widget child;

  @override
  State<FeatureUpdateGate> createState() => _FeatureUpdateGateState();
}

class _FeatureUpdateGateState extends State<FeatureUpdateGate> {
  FeatureUpdateBlockingRoute? _blockingRoute;
  bool _optionalDialogOpen = false;

  void _onStateChanged(BuildContext context, FeatureUpdateState state) {
    switch (state) {
      case FeatureUpdateOptional(:final update):
        unawaited(_showOptional(context, update));
      case FeatureUpdateRequired(:final update):
        _showRequired(update);
      default:
        _removeBlockingRoute();
    }
  }

  Future<void> _showOptional(BuildContext context, FeatureUpdate update) async {
    if (_optionalDialogOpen || !mounted) return;
    _optionalDialogOpen = true;
    try {
      await FeatureUpdateOptionalDialog.show(context, update);
    } finally {
      _optionalDialogOpen = false;
      widget.bloc.add(const FeatureUpdateDismissed());
    }
  }

  void _showRequired(FeatureUpdate update) {
    if (_blockingRoute != null) return;
    final navigator = widget.navigatorKey.currentState;
    if (navigator == null) return;

    final route = FeatureUpdateBlockingRoute(
      update: update,
      onAction: () => widget.bloc.add(const FeatureUpdateActionPressed()),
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
      child: BlocListener<FeatureUpdateBloc, FeatureUpdateState>(
        listener: _onStateChanged,
        child: widget.child,
      ),
    );
  }
}
