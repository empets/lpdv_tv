# Proposal

## Why

L'application n'a aucun moyen d'informer les utilisateurs qu'une nouvelle fonctionnalité est disponible, ni de bloquer l'usage lorsqu'une mise à jour est requise pour continuer. Les utilisateurs découvrent les nouveautés par hasard et aucune barrière n'existe pour les versions obsolètes.

## What Changes

- Au lancement de l'app, vérification auprès de l'API si une nouvelle fonctionnalité est disponible (`FeatureUpdate` : id, titre, description, isRequired).
- Fonctionnalité **non requise** : dialog/bottom sheet dismissable avec boutons « Découvrir » / « Plus tard » ; plus jamais réaffiché une fois vu ou ignoré (flag persisté dans `SharedPreferences`).
- Fonctionnalité **requise** : écran bloquant non dismissable, retour système désactivé (`PopScope(canPop: false)`), un seul bouton d'action (« Mettre à jour » / « Continuer ») ; le reste de l'app est inaccessible tant que l'action n'est pas faite.
- **Fail-open** : en cas d'erreur réseau ou de réponse invalide, aucun blocage ni affichage.
- Intégration via un listener global dans le wrapper de l'app (`lib/my_app.dart`), sur le modèle de `OfflineScreenPresenter`.
- Nouvelle feature Clean Architecture + BLoC : `lib/feature/feature_update/` (domaine / data / presentation).

## Capabilities

### New Capabilities

- `feature-update`: information au lancement d'une nouvelle fonctionnalité (affichage dismissable si non requise, écran bloquant si requise), mémorisation de la vue et fail-open en cas d'erreur.

### Modified Capabilities

<!-- None: no existing spec covers feature-update announcement or blocking. -->

## Impact

- `lib/my_app.dart` : création du `FeatureUpdateBloc`, listener global et affichage (dialog dismissable / route bloquante) au-dessus de `SessionSwitcher`.
- `lib/feature/feature_update/` : nouvelle feature (entité freezed, usecases, repository, remote service, modèle freezed + json_serializable, bloc, écran bloquant).
- `lib/core/injection/injection_container.config.dart` : régénéré via build_runner (injectable).
- `shared_preferences` : déjà déclaré dans `pubspec.yaml` mais jamais utilisé jusqu'ici ; premier wrapper de stockage local (sur le modèle de `AuthTokenStorage`).
- API : nouvel endpoint de vérification (chemin exact à confirmer avec le backend, isolé dans le remote service).
- Tests : `test/feature/feature_update/` (bloc, repository, remote service, modèle, écran bloquant).