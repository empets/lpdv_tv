import 'package:equatable/equatable.dart';

/// État de l'enregistrement de vue de contenu.
abstract class ContentViewState extends Equatable {
  const ContentViewState();

  @override
  List<Object> get props => [];
}

/// Enregistrement en cours.
class ContentViewLoading extends ContentViewState {}

/// Vue enregistrée avec succès (`viewed: true`).
class ContentViewRecorded extends ContentViewState {
  const ContentViewRecorded();
}

/// Échec de l'enregistrement (l'affichage n'est pas bloqué).
class ContentViewError extends ContentViewState {
  final String message;
  const ContentViewError(this.message);

  @override
  List<Object> get props => [message];
}
