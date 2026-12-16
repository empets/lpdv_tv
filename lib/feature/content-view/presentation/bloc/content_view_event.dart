import 'package:equatable/equatable.dart';

/// Événement d'enregistrement de vue de contenu.
abstract class ContentViewEvent extends Equatable {
  const ContentViewEvent();

  @override
  List<Object> get props => [];
}

/// Demande d'enregistrement de la vue d'un contenu.
class RecordContentViewEvent extends ContentViewEvent {
  final String contentId;
  const RecordContentViewEvent(this.contentId);

  @override
  List<Object> get props => [contentId];
}
