import 'package:equatable/equatable.dart';

/// Événements de la vérification d'une nouvelle fonctionnalité.
abstract class FeatureUpdateEvent extends Equatable {
  const FeatureUpdateEvent();

  @override
  List<Object> get props => [];
}

/// Demande de vérification au lancement.
class FeatureUpdateCheckRequested extends FeatureUpdateEvent {
  const FeatureUpdateCheckRequested();
}

/// L'annonce non requise a été vue ou ignorée.
class FeatureUpdateDismissed extends FeatureUpdateEvent {
  const FeatureUpdateDismissed();
}

/// L'action unique de l'annonce requise a été effectuée.
class FeatureUpdateActionPressed extends FeatureUpdateEvent {
  const FeatureUpdateActionPressed();
}
