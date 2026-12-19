import 'package:equatable/equatable.dart';

/// États du contrôle de version de l'application.
abstract class AppVersionState extends Equatable {
  const AppVersionState();

  @override
  List<Object> get props => [];
}

class AppVersionInitial extends AppVersionState {
  const AppVersionInitial();
}

/// Version à jour, ou contrôle impossible : l'app reste utilisable.
class AppVersionUpToDate extends AppVersionState {
  const AppVersionUpToDate();
}

/// Version obsolète : l'app doit rester bloquée.
class AppVersionOutdated extends AppVersionState {
  const AppVersionOutdated();
}
