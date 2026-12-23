# Proposal

## Why

L'application possède déjà un contrôle de version forcé (`add-app-version-check`) branché sur Firebase Realtime Database, mais il ne sait pas informer l'utilisateur qu'une nouvelle version est disponible sans le bloquer : soit il bloque, soit il n'affiche rien. Il manque donc un parcours de mise à jour progressif (notification facultative puis blocage obligatoire) pilotable depuis la console Firebase `epbomie`, avec un lien store exploitable.

## What Changes

- Étendre le contrôle de version existant (`lib/feature/app_version/`) pour distinguer trois décisions au lancement : **mise à jour obligatoire**, **mise à jour facultative disponible**, ou **à jour**.
- Lire la politique de version depuis le nœud Realtime Database existant `app_config/version_control` du projet Firebase `epbomie`, avec les champs `isRequiredToUpdate`, `requiredVersion`, et de nouveaux champs optionnels `latestVersion` et `storeUrl`.
- **Mise à jour obligatoire** : conserver l'écran bloquant non fermable actuel (retour système désactivé, bouton unique « Mettre à jour » ouvrant le store).
- **Mise à jour facultative** : afficher au lancement un dialogue dismissible « Mise à jour disponible » avec les actions « Plus tard » et « Mettre à jour » ; l'application reste utilisable si l'utilisateur reporte.
- Mémoriser localement le report par version (`SharedPreferences`) : « Plus tard » ou fermeture ne réaffiche plus la notification pour cette version, mais une version `latestVersion` plus récente la réaffiche.
- Résoudre l'URL du store depuis le champ `storeUrl` du nœud Firebase, avec repli sur `AppFirebase.storeUrl`.
- Mettre à jour la documentation de vérification manuelle et couvrir les nouveaux cas par des tests unitaires/widget.
- **Fail-open** conservé : toute erreur réseau, valeur absente/illisible ou échec de lecture n'affiche rien et n'interrompt jamais l'application.

## Capabilities

### New Capabilities

- Aucune nouvelle capability : le comportement est rattaché à `app-version-check`, déjà définie par le changement actif.

### Modified Capabilities

- `app-version-check`: ajout de la détection de version facultative, du dialogue de notification, de la mémorisation du report et de la résolution du lien store, en plus du blocage forcé existant.

## Impact

- `lib/feature/app_version/` : politique de version distante (`AppVersionPolicy`/modèle), repository, usecases, stockage local du report, BLoC (nouveaux états/événements), dialogue optionnel et `AppVersionGate`.
- `lib/config/app_firebase.dart` : chemin `app_config/version_control` et URL de store de repli (actuellement `storeUrl` vide).
- Réégénération de l'injection de dépendances (`injectable`/`build_runner`) si de nouveaux services annotés sont ajoutés.
- Aucun changement d'API backend ; Firebase Realtime Database du projet `epbomie` à configurer avec le nouveau format de nœud.
- Tests : extension de `test/feature/app_version/` (remote, repository, stockage, usecase, BLoC, dialog/gate, écran bloquant) et fiche `docs/verification/app-version-check.md`.
- La console Firebase n'est pas accessible sans authentification depuis l'environnement de développement ; la configuration réelle du nœud et l'URL store restent à appliquer/confirmer (voir design.md — Open Questions).
