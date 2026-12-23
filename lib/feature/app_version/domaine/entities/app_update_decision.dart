import 'package:equatable/equatable.dart';

import 'app_version.dart';

enum AppUpdateDecisionKind { none, optional, required }

/// Décision issue de la comparaison entre version installée et politique.
class AppUpdateDecision extends Equatable {
  const AppUpdateDecision._(this.kind, this.latestVersion, this.storeUrl);

  const AppUpdateDecision.none()
    : this._(AppUpdateDecisionKind.none, null, null);

  const AppUpdateDecision.optional({
    required AppVersion latestVersion,
    String? storeUrl,
  }) : this._(AppUpdateDecisionKind.optional, latestVersion, storeUrl);

  const AppUpdateDecision.required({String? storeUrl})
    : this._(AppUpdateDecisionKind.required, null, storeUrl);

  final AppUpdateDecisionKind kind;
  final AppVersion? latestVersion;
  final String? storeUrl;

  @override
  List<Object?> get props => [kind, latestVersion, storeUrl];
}
