/// Valeurs brutes lues dans le nœud Realtime Database `app_config/version_control`.
class AppVersionPolicyModel {
  const AppVersionPolicyModel({
    this.isRequiredToUpdate = false,
    this.requiredVersion,
    this.latestVersion,
    this.storeUrl,
  });

  final bool isRequiredToUpdate;
  final String? requiredVersion;
  final String? latestVersion;
  final String? storeUrl;
}
