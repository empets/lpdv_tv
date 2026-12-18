import 'package:equatable/equatable.dart';

import 'package:lpdv_tv/feature/feature_update/domaine/entities/feature_update.dart';

/// États de la vérification d'une nouvelle fonctionnalité.
abstract class FeatureUpdateState extends Equatable {
  const FeatureUpdateState();

  @override
  List<Object> get props => [];
}

/// Vérification en cours.
class FeatureUpdateInitial extends FeatureUpdateState {
  const FeatureUpdateInitial();
}

/// Aucune annonce à afficher.
class FeatureUpdateNone extends FeatureUpdateState {
  const FeatureUpdateNone();
}

/// Annonce non requise à afficher, dismissable.
class FeatureUpdateOptional extends FeatureUpdateState {
  const FeatureUpdateOptional(this.update);

  final FeatureUpdate update;

  @override
  List<Object> get props => [update];
}

/// Annonce requise à afficher, bloquante.
class FeatureUpdateRequired extends FeatureUpdateState {
  const FeatureUpdateRequired(this.update);

  final FeatureUpdate update;

  @override
  List<Object> get props => [update];
}
