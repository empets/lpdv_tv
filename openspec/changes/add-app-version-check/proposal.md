# Proposal

## Why

L'application ne connaît pas sa propre version par rapport à une version minimale imposée. Quand une version obsolète doit cesser d'être utilisée (incompatibilité API, correctif de sécurité), aucun moyen ne permet d'en informer les utilisateurs ni de les orienter vers le store. La version minimale doit pouvoir être changée à distance, sans publier une nouvelle build.

## What Changes

- Au lancement de l'application, comparer la version installée à une version minimale publiée dans Firebase Realtime Database (projet `epbomie`).
- Version installée inférieure à la version minimale : écran bloquant non fermable, retour système désactivé, un seul bouton « Mettre à jour » qui ouvre la page de l'application sur le store.
- Version installée égale ou supérieure à la version minimale : rien ne s'affiche.
- **Fail-open** : en cas d'erreur réseau, de donnée absente ou illisible, ou d'échec de la lecture, l'application reste utilisable normalement.
- Nouvelle fonctionnalité Clean Architecture + BLoC : `lib/feature/app_version/`, avec un branchement global dans `lib/my_app.dart`.
- Ajout d'une dépendance directe : `package_info_plus` (déjà résolue dans `pubspec.lock`, jamais déclarée dans `pubspec.yaml`).

## Capabilities

### New Capabilities

- `app-version-check`: contrôle de la version installée au lancement, blocage de l'application sous la version minimale, ouverture du store, et fail-open en cas d'erreur.

### Modified Capabilities

<!-- Aucune spec existante ne couvre le contrôle de version (voir openspec/specs). -->

## Impact

- `lib/feature/app_version/` : nouvelle fonctionnalité (comparaison de versions, source distante Realtime Database, repository, usecases, BLoC, écran bloquant).
- `lib/my_app.dart` : création du BLoC au démarrage et affichage de l'écran bloquant au-dessus de `SessionSwitcher`, à côté de `FeatureUpdateGate`.
- `pubspec.yaml` : `package_info_plus` en dépendance directe.
- `lib/core/injection/injection_container.config.dart` : régénéré via build_runner (injectable).
- Firebase Realtime Database (projet `epbomie`) : nouveau nœud de configuration lu par l'application ; chemin et format à confirmer (voir design.md — Open Questions).
- Tests : `test/feature/app_version/` (comparaison de versions, source distante, repository, BLoC, écran bloquant) et fiche de vérification manuelle sur appareil.
- Store : l'URL de l'application sur le store doit être connue pour le bouton « Mettre à jour » (voir design.md — Open Questions).
