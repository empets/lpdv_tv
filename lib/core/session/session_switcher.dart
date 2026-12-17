import 'package:flutter/widgets.dart';
import 'package:lpdv_tv/core/session/session_controller.dart';

/// Affiche la racine authentifiée ou non selon [controller].
///
/// Chaque transition change la clé du sous-arbre pour reconstruire
/// complètement l'écran affiché (aucune navigation manuelle).
class SessionSwitcher extends StatelessWidget {
  const SessionSwitcher({
    super.key,
    required this.controller,
    required this.loadingBuilder,
    required this.unauthenticatedBuilder,
    required this.authenticatedBuilder,
  });

  final SessionController controller;
  final WidgetBuilder loadingBuilder;
  final WidgetBuilder unauthenticatedBuilder;
  final WidgetBuilder authenticatedBuilder;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        if (!controller.isResolved) {
          return loadingBuilder(context);
        }
        final status = controller.status;
        return KeyedSubtree(
          key: ValueKey(status),
          child: status == SessionStatus.authenticated
              ? authenticatedBuilder(context)
              : unauthenticatedBuilder(context),
        );
      },
    );
  }
}
