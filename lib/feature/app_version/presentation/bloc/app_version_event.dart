import 'package:equatable/equatable.dart';

/// Événements du contrôle de version de l'application.
abstract class AppVersionEvent extends Equatable {
  const AppVersionEvent();

  @override
  List<Object> get props => [];
}

/// Demande de comparaison avec la politique de version distante.
class AppVersionCheckRequested extends AppVersionEvent {
  const AppVersionCheckRequested();
}

/// L'utilisateur a appuyé sur « Mettre à jour ».
class AppVersionUpdatePressed extends AppVersionEvent {
  const AppVersionUpdatePressed();
}

/// L'utilisateur a reporté ou fermé la notification facultative.
class AppVersionDismissed extends AppVersionEvent {
  const AppVersionDismissed();
}
