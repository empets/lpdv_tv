import 'package:equatable/equatable.dart';

import 'app_version.dart';

/// Politique de version distante (versions requises et disponible + lien store).
class AppVersionPolicy extends Equatable {
  const AppVersionPolicy({
    this.isRequiredToUpdate = false,
    this.requiredVersion,
    this.latestVersion,
    this.storeUrl,
  });

  final bool isRequiredToUpdate;
  final AppVersion? requiredVersion;
  final AppVersion? latestVersion;
  final String? storeUrl;

  @override
  List<Object?> get props => [
    isRequiredToUpdate,
    requiredVersion,
    latestVersion,
    storeUrl,
  ];
}
