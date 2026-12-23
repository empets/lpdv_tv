# Design

## Context

Voir `proposal.md` (Why).

État observé dans le code (changement `add-app-version-check` en cours, déjà partiellement implémenté) :

- `lib/feature/app_version/` existe avec `AppVersion` (comparaison numérique), `AppVersionInfo` (`package_info_plus`), `AppVersionNodeReader` (lit `AppFirebase.versionNodePath = 'app_config/version_control'` dans Firebase Realtime Database), `AppVersionRemoteService`, `AppVersionRepository`, `CheckAppVersionUseCase`, `OpenStoreUsecase`, `AppVersionBloc`, `AppVersionGate` et `AppVersionBlockingScreen`.
- Le remote service lit actuellement uniquement `isRequiredToUpdate` et `requiredVersion` : si `isRequiredToUpdate != true`, il retourne `null` et aucune notification n'est possible. `latestVersion` et `storeUrl` ne sont pas lus.
- `AppFirebase.storeUrl` est vide dans `lib/config/app_firebase.dart` ; `StoreLauncher` ouvre `AppFirebase.storeUrl`.
- `FeatureUpdateGate` (changement `add-feature-update-notification`) est déjà branché dans `MyApp` ; `AppVersionGate` l'enveloppe. Les deux vérifications sont lancées en post-frame au démarrage.
- Aucune dépendance `firebase_remote_config` ni `cloud_firestore` ; `firebase_database`, `package_info_plus`, `shared_preferences` et `url_launcher` sont déjà présentes.
- La console Firebase `epbomie` n'est pas accessible sans authentification depuis l'environnement de développement ; le nœud réel et l'URL store devront être configurés/confirmés.

## Goals / Non-Goals

**Goals:**

- Décider au lancement entre trois états : obligatoire, facultative, à jour.
- Conserver le blocage existant pour la mise à jour obligatoire et ajouter une notification facultative dismissible avec report mémorisé par version.
- Lire la politique complète (`isRequiredToUpdate`, `requiredVersion`, `latestVersion`, `storeUrl`) depuis le nœud Realtime Database existant `app_config/version_control`.
- Rester fail-open sur toute erreur de lecture/écriture, version illisible ou store indisponible.
- Garder les tests existants et couvrir les nouveaux comportements.

**Non-Goals:**

- Pas de téléchargement/installation direct d'APK, pas de mise à jour en cours de session (uniquement au lancement).
- Pas de migration vers Remote Config ni de nouvelle dépendance Firebase.
- Pas de refonte de `FeatureUpdateGate` (les annonces de fonctionnalités restent indépendantes).
- Pas de blocage si la version installée est à jour ou si la politique est illisible.

## Decisions

### 1. Source distante et contrat du nœud Realtime Database

Conserver le nœud existant `app_config/version_control` du projet Firebase `epbomie` et l'étendre de façon rétrocompatible :

```json
{
  "isRequiredToUpdate": true,
  "requiredVersion": "1.3.0",
  "latestVersion": "1.4.0",
  "storeUrl": "https://play.google.com/store/apps/details?id=..."
}
```

- `isRequiredToUpdate` : booléen, active le blocage si `true`.
- `requiredVersion` : version minimale obligatoire (inchangée).
- `latestVersion` : version la plus récente publiée ; nouvelle clé facultative. Absente ou illisible → aucune notification facultative.
- `storeUrl` : URL du store ; nouvelle clé facultative. Si absente ou invalide → repli sur `AppFirebase.storeUrl`.
- Les champs inconnus sont ignorés ; un nœud absent/vide ou une erreur de lecture → aucune action (fail-open).

`AppVersionRemoteService` retourne désormais une politique (ex. `AppVersionPolicy` / modèle immuable contenant `requiredVersion`, `isRequiredToUpdate`, `latestVersion`, `storeUrl`), et non plus une simple chaîne minimale. `AppVersionRepository` expose `getVersionPolicy()` (ou `getUpdatePolicy()`) avec parsing des versions en `AppVersion?`. Les tests remote/repository existants sont adaptés et étendus (nœud absent, clés partielles, valeurs illisibles, erreur).

### 2. Décision de mise à jour

Créer un type de décision (dans le domaine), par exemple `AppUpdateDecision` :

- `required` : `isRequiredToUpdate == true` et `requiredVersion` valide et `installedVersion < requiredVersion`.
- `optional` : non requis et `latestVersion` valide et `installedVersion < latestVersion` et version non déjà reportée pour cette `latestVersion`.
- `none` : sinon (version à jour, politique absente/illisible, erreur, version installée illisible).

La priorité est : **obligatoire > facultative > aucune**. `requiredVersion` invalide/absente ne déclenche jamais de blocage ; `latestVersion` invalide/absente ne déclenche jamais de notification. Le usecase `CheckAppVersionUseCase` (ou un usecase dédié) retourne la décision et la politique associée ; le BLoC reste responsable de l'orchestration et du report.

### 3. Stockage local du report

Créer `AppUpdateDismissedStorage` (sous `lib/feature/app_version/data/local_service/` ou `lib/core/storage/`), sur le modèle de `FeatureUpdateSeenStorage` :

- `SharedPreferences`, clé `dismissedAppVersion` (ou `dismissedUpdateVersion`), valeur = `latestVersion` reportée.
- `Future<String?> getDismissedVersion()`, `Future<void> markDismissed(String version)` ; lecture/écriture tolérantes aux erreurs (retour `null`/échec silencieux).
- Injection via `@lazySingleton` et constructeur acceptant `SharedPreferences?` pour les tests ; régénérer `injection_container.config.dart`.
- `latestVersion` différente de la valeur reportée → notification à nouveau affichée. Une mise à jour obligatoire ignore le report.

### 4. Modèle BLoC/états

États (`AppVersionState`, Equatable) :

- `AppVersionInitial`
- `AppVersionUpToDate`
- `AppVersionOptionalUpdate` (porte la version `latestVersion` et l'URL store résolue)
- `AppVersionOutdated` (mise à jour obligatoire, comme aujourd'hui)

Événements :

- `AppVersionCheckRequested` : lit la politique + version installée + report, calcule la décision ; toute erreur → `AppVersionUpToDate`.
- `AppVersionUpdatePressed` : ouvre le store via `OpenStoreUsecase` ; l'écran bloquant reste affiché si ouverture impossible ; pour le dialogue facultatif, le gate ferme le dialogue quel que soit le résultat.
- `AppVersionDismissed` (facultatif) : mémorise `latestVersion` dans le stockage local et passe à `AppVersionUpToDate`/état sans dialogue.

Tests `bloc_test` : obligatoire prioritaire, facultative, à jour, version reportée → aucune notification, nouvelle version → notification, erreur/fail-open, store indisponible.

### 5. UI : dialogue facultatif, écran bloquant et gate

- Créer `AppVersionOptionalDialog` (titre « Mise à jour disponible », message avec la version disponible, actions « Plus tard » et « Mettre à jour », `barrierDismissible: true`, thème via `MyPalette.of(context)` + `screenutil`). « Plus tard », retour système, tap extérieur ou « Mettre à jour » ferment le dialogue ; toute fermeture déclenche l'événement de report (sauf si store ouverture échoue : le dialogue se ferme quand même et l'app reste accessible).
- Adapter `AppVersionGate` :
  - `AppVersionOutdated` : route bloquante existante (priorité haute, `PopScope(canPop: false)`, bouton unique « Mettre à jour »). Si un dialogue facultatif est ouvert, le fermer avant/avec la route bloquante.
  - `AppVersionOptionalUpdate` : `showDialog` du dialogue facultatif via le navigateur racine (`navigatorKey`), garde anti-doublon ; ne pas empiler plusieurs dialogues.
  - `AppVersionUpToDate` : retirer la route bloquante et fermer le dialogue éventuel.
  - Le BLoC ne doit pas ré-émettre le même état au même lancement (garde anti-doublon du gate, comme aujourd'hui pour le blocage).
- Résolution URL store : `storeUrl` de la politique distante si valide, sinon `AppFirebase.storeUrl`. `StoreLauncher`/`OpenStoreUsecase` accepte l'URL résolue (ou le usecase lit la politique courante) ; tests avec launcher mocké. Si aucune URL valide → ouverture impossible, comportement décrit ci-dessus (bloquant reste, facultatif se ferme).
- Interaction avec `FeatureUpdateGate` : conserver le branchement actuel dans `MyApp` ; le blocage version reste la priorité visuelle (route opaque au-dessus). La notification facultative de version est indépendante de l'annonce de fonctionnalité ; ne pas modifier le comportement de `FeatureUpdateGate` dans ce changement.

### 6. Tests

- Étendre `test/feature/app_version/data/app_version_remote_service_test.dart` (nœud complet, `latestVersion` absente/illisible, `storeUrl`, `isRequiredToUpdate` false, erreur).
- Étendre `app_version_repository_test.dart`, `app_version_usecase_test.dart`, `app_version_bloc_test.dart`.
- Nouveau `test/feature/app_version/data/app_update_dismissed_storage_test.dart` (`SharedPreferences.setMockInitialValues`, persistance entre instances, erreur).
- Nouveau test widget du dialogue facultatif (`test/feature/app_version/presentation/app_version_optional_dialog_test.dart`) et extension des tests `app_version_gate_test.dart`/`app_version_blocking_screen_test.dart` (priorité obligatoire, dialogue unique, fermeture/report, action store).
- Mettre à jour `docs/verification/app-version-check.md` avec le format JSON et les cas facultatif/obligatoire/report.
- Vérifier avec `flutter analyze` et les suites `test/feature/app_version/` + suites ciblées.

## Risks / Trade-offs

- [Nœud Firebase réel non accessible depuis l'environnement] → contrat isolé dans le remote service et documenté ; configuration console à confirmer (clés `latestVersion`/`storeUrl`, URL Play Store).
- [Conflit avec `FeatureUpdateGate` au lancement] → blocage version prioritaire en route opaque ; notification facultative gérée par le gate version ; tests de non-régression des deux gates.
- [Report trop agressif] → mémorisation par `latestVersion` uniquement ; toute nouvelle version publiée redéclenche la notification et un blocage obligatoire ignore le report.
- [URL de store vide] → résolution policy → `AppFirebase.storeUrl` ; comportement fail-safe documenté et testé.
- [Écriture SharedPreferences en échec] → fail-open : l'app reste accessible ; le report pourra être réaffiché au prochain lancement.
- [Régression du blocage existant] → conserver les tests et le comportement `PopScope(canPop: false)`/bouton unique.

## Migration Plan

Changement additif sur la fonctionnalité `app_version` existante : modèle politique, stockage du report, états/événements BLoC, dialogue optionnel et gate. Régénérer l'injection (`dart run build_runner build --delete-conflicting-outputs`) si de nouveaux `@lazySingleton`/`@injectable` sont ajoutés. Aucune migration de données ; la clé SharedPreferences `dismissedAppVersion` est nouvelle et optionnelle. Déployer avec un nœud `app_config/version_control` configuré (au minimum `latestVersion` et/ou `requiredVersion`/`isRequiredToUpdate` + `storeUrl`). Rollback : retirer le dialogue optionnel et le stockage de report, conserver le comportement de blocage existant.

## Open Questions

- Confirmer dans la console Firebase `epbomie` le format final du nœud `app_config/version_control` (`latestVersion`, `storeUrl`) et l'URL réelle du store (Play Store / App Store) ; la console nécessite une authentification non disponible depuis l'environnement de développement.
- Confirmer si `storeUrl` doit être surchargeable depuis Firebase (proposé) ou uniquement dans `AppFirebase.storeUrl` ; le design retient la surcharge Firebase avec repli sur la constante.
