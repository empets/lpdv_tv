import 'package:flutter/widgets.dart';
import 'package:lpdv_tv/core/session/session_controller.dart';

/// Expose le [SessionController] aux écrans (login, paramètres) afin qu'ils
/// signalent une transition de session sans naviguer eux-mêmes.
class SessionScope extends InheritedNotifier<SessionController> {
  const SessionScope({
    super.key,
    required SessionController controller,
    required super.child,
  }) : super(notifier: controller);

  /// Lecture sans abonnement : adaptée aux callbacks d'événements.
  static SessionController? maybeOf(BuildContext context) =>
      context.getInheritedWidgetOfExactType<SessionScope>()?.notifier;
}
