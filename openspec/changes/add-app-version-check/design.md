# Design

## Context

Voir `proposal.md` (Why). L'app est une Flutter app Clean Architecture + BLoC : features sous `lib/feature/<name>/` avec `domaine/`, `data/` et `presentation/`. Les repositories retournent `Either<Failure, T>` (dartz). DI : get_it + injectable (`lib/core/injection/injection_container.dart`, config générée). Le wrapper `lib/my_app.dart` possède un `GlobalKey<NavigatorState>` et héberge déjà `FeatureUpdateGate` (changement `add-feature-update-notification`), qui pousse une `PageRoute` opaque au-dessus de tout pour son cas bloquant.

État observé :

- Aucun code de contrôle de version n'existe dans `lib/`.
- `pubspec.yaml` déclare `version: 1.0.0+1` ; `package_info_plus` est résolu dans `pubspec.lock` mais n'est pas une dépendance directe.
- `firebase_database` est une dépendance directe ; `firebase_remote_config` et `cloud_firestore` ne le sont pas.
- `url_launcher` est une dépendance directe, déjà utilisée par plusieurs écrans.

## Goals / Non-Goals

**Goals:**

- Décider du blocage à partir de deux seules données : la version installée et la version minimale distante.
- Réutiliser le mécanisme de route opaque éprouvé pour l'écran bloquant.
- Fail-open sur toute erreur, y compris valeurs de version malformées.

**Non-Goals:**

- Pas de suggestion de mise à jour facultative : une version plus récente que la minimale ne déclenche rien.
- Pas de téléchargement ni d'installation directe de l'APK.
- Pas de vérification en cours de session : uniquement au lancement.
- Pas de nouvelle dépendance Firebase.

## Decisions

### 1. Source distante : Realtime Database

La version minimale est lue dans Firebase Realtime Database, déjà dans le projet, via un remote service isolé derrière une interface.

- Chemin confirmé : `app_config/version_control`.
- Format confirmé : `{ "isRequiredToUpdate": false, "requiredVersion": "9.0.0" }`.
- `isRequiredToUpdate` à `false`, absent ou nul, ou `requiredVersion` vide → « aucune version minimale ». Les autres champs du nœud ne sont pas lus.
- Firebase est initialisé au démarrage (`AppFirebase.initialize()` dans chaque `main*.dart`), faute de quoi toute lecture échoue et le contrôle échoue sans blocage.

Alternative écartée : Remote Config — produit prévu pour cet usage, mais il ajouterait une dépendance et exige une configuration console supplémentaire ; Realtime Database est déjà intégré.

### 2. Version installée : `package_info_plus`

La version installée est lue via `PackageInfo.fromPlatform()`. Le paquet est déjà résolu dans le lockfile ; il devient une dépendance directe dans `pubspec.yaml`, sans nouvelle résolution. La lecture est enveloppée dans une source injectable (`AppVersionInfo`) pour que les tests n'appellent pas la plateforme.

Alternative écartée : constante de compilation à partir de `pubspec.yaml` — une constante ne reflète pas la version réellement installée en cas de build hétérogène.

### 3. Comparaison de versions : valeur `AppVersion` dédiée

Un type valeur `AppVersion` compare les numéros par segments numériques (`1.10.0 > 1.9.0`). Une chaîne qui n'est pas `majeur.mineur.révision` (préfixe `v` toléré) est rejetée et traitée comme illisible. Aucune dépendance externe : la règle est courte et doit rester testée unitairement.

Alternative écartée : paquet `pub_semver` — inutile pour trois segments numériques.

### 4. BLoC et écran bloquant

- États : `AppVersionInitial`, `AppVersionUpToDate`, `AppVersionOutdated`.
- Événement `AppVersionCheckRequested` : compare les versions ; toute erreur ou illisibilité → `AppVersionUpToDate` (fail-open).
- Événement `AppVersionUpdatePressed` : ouvre le lien du store via un usecase ; l'état reste `AppVersionOutdated` que l'ouverture réussisse ou échoue.
- Écran : `AppVersionBlockingScreen` sous `PopScope(canPop: false)`, poussé par une `AppVersionBlockingRoute extends PageRoute<void>` opaque, sur le modèle de `FeatureUpdateBlockingRoute`. Retour à `AppVersionUpToDate` → `navigator.removeRoute(route)`.

Alternative écartée : fusionner avec `FeatureUpdateBloc` — deux règles de déclenchement et deux sources distinctes ; un BLoC dédié garde chaque règle testable isolément.

### 5. Branchement global

Dans `lib/my_app.dart` : création de l'AppVersionBloc dans `initState`, vérification déclenchée en post-frame, `AppVersionGate` enveloppant le contenu sous `MaterialApp`, fermeture du bloc dans `dispose`. Priorité d'affichage : la route de version est poussée avant celle de fonctionnalité ; en cas de conflit, le blocage de version reste dessous et l'annonce de fonctionnalité se referme seule.

### 6. Tests

- Comparaison de versions : unitaire, tous les cas de la spec.
- Source distante : Realtime Database mocké (nœud absent, objet, valeur illisible, erreur).
- Repository : versions lues et résultat attendu, fail-open.
- BLoC : `bloc_test` avec repository mocké.
- Écran bloquant et gate : widget tests, retour système sans effet, bouton unique, pas de doublon.
- Fiche manuelle : `docs/verification/app-version-check.md`, à exécuter sur le téléphone.

## Risks / Trade-offs

- [Chemin et format du nœud Realtime Database non confirmés] → contrat isolé dans le remote service ; à valider dans la console avant mise en production.
- [Le blocage dépend d'une lecture distante] → fail-open : une lecture en échec ne bloque jamais personne.
- [Erreurs de saisie dans la console (version trop haute)] → la valeur illisible est ignorée ; une valeur valide trop haute bloque tous les utilisateurs, la correction se fait dans la console sans build.
- [Conflit avec l'écran offline] → le check échoue sans réseau (fail-open) ; aucune route de version n'est poussée.
- [La CLI `firebase` n'est pas installée sur le poste de développement] → la lecture du nœud réel est différée ; les tests utilisent des données simulées.

## Migration Plan

Changement additif : nouvelle fonctionnalité, dépendance directe ajoutée, config injectable régénérée, branchement dans `my_app.dart`. Créer le nœud `config/appVersion` dans Realtime Database avant la mise en production. Rollback : retirer `AppVersionGate` et la création du bloc dans `my_app.dart`.

## Open Questions

- Chemin exact du nœud Realtime Database et nom de la clé (`config/appVersion` / `minimumVersion` supposés) — à confirmer dans la console du projet `epbomie`.
- URL de l'application sur le store (Play Store, App Store) — à fournir ; stockée à un seul endroit, ajustable sans impact structurel.
