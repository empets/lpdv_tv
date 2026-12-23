import 'package:equatable/equatable.dart';

import 'package:lpdv_tv/feature/app_version/domaine/entities/app_version.dart';

/// États du contrôle de version de l'application.
abstract class AppVersionState extends Equatable {
  const AppVersionState();

  @override
  List<Object?> get props => [];
}

class AppVersionInitial extends AppVersionState {
  const AppVersionInitial();
}

/// Version à jour, ou contrôle impossible : l'app reste utilisable.
class AppVersionUpToDate extends AppVersionState {
  const AppVersionUpToDate();
}

/// Mise à jour facultative disponible (dialogue dismissible).
class AppVersionOptionalUpdate extends AppVersionState {
  const AppVersionOptionalUpdate(this.latestVersion);

  final AppVersion latestVersion;

  @override
  List<Object?> get props => [latestVersion];
}

/// Version obsolète : l'app doit rester bloquée.
class AppVersionOutdated extends AppVersionState {
  const AppVersionOutdated();
}
