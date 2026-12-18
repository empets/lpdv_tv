# Tasks

## 1. Baseline locale

- [ ] 1.1 Exécuter `flutter pub get`, `flutter analyze` et `flutter test` localement et consigner dans la PR le nombre de violations et de tests en échec avant tout durcissement ; vérification : sorties des trois commandes reportées dans la description de la PR.
- [ ] 1.2 Exécuter `dart format --output=none --set-exit-if-changed lib test` pour mesurer l’écart de formatage actuel ; vérification : liste des fichiers non formatés obtenue sans modifier le dépôt.
- [ ] 1.3 Appliquer `dart format lib test` dans un commit dédié si des fichiers non générés sont concernés ; vérification : `dart format --output=none --set-exit-if-changed lib test` ne signale plus aucun fichier non généré.

## 2. Durcissement des lints

- [ ] 2.1 Mettre à jour `analysis_options.yaml` pour inclure `package:very_good_analysis/analysis_options.yaml` et exclure `lib/gen/**`, `**/*.freezed.dart`, `**/*.g.dart`, `**/*.config.dart` en plus des dossiers de plateforme ; vérification : le fichier est valide et `flutter analyze` s’exécute sans erreur de configuration.
- [ ] 2.2 Corriger les violations introduites par `very_good_analysis` par lots (ou les consigner si le mode avertissement est encore actif) ; vérification : `flutter analyze --fatal-infos --fatal-warnings` passe avec zéro problème sur les fichiers non générés.

## 3. Workflow de qualité

- [ ] 3.1 Créer `.github/workflows/ci.yml` avec un job `quality` déclenché sur `pull_request` et `push` vers `main` et `preprod`, utilisant `actions/checkout`, `subosito/flutter-action@v2` (channel `stable`, cache activé) puis `flutter pub get`, formatage ciblé, `flutter analyze --fatal-infos --fatal-warnings` et `flutter test --coverage` ; vérification : le workflow est valide (lint YAML/actionlint ou exécution sur une PR de test) et les trois étapes s’exécutent.
- [ ] 3.2 Ajouter le filtrage des fichiers générés à l’étape de formatage du workflow afin que `*.freezed.dart`, `*.g.dart`, `*.config.dart` et `lib/gen/**` soient ignorés ; vérification : une PR de test modifiant un fichier généré ne déclenche pas d’échec de formatage.
- [ ] 3.3 Configurer le mode avertissement initial (par exemple `continue-on-error` sur les étapes de vérification ou une entrée `workflow_dispatch` dédiée) et le documenter dans le workflow ; vérification : une PR de test avec une violation volontaire montre l’échec sans bloquer la fusion.
- [ ] 3.4 Ajouter le cache des dépendances Pub et la configuration `concurrency` pour annuler les exécutions obsolètes sur une même PR ; vérification : deux push successifs sur une PR n’exécutent qu’une exécution active.
- [ ] 3.5 Créer `.github/workflows/commitlint.yml` vérifiant les messages de commit des PR avec une action `commitlint` (règles Conventional Commits) ; vérification : une PR contenant un commit `test message` échoue au job `commitlint`, une PR avec `feat: ...` réussit.

## 4. Modèle de PR et documentation

- [ ] 4.1 Créer `.github/pull_request_template.md` avec une checklist (format, analyse, tests, pas de fichier généré édité à la main, message de commit conventionnel) ; vérification : le fichier apparaît dans le formulaire de nouvelle PR GitHub.
- [ ] 4.2 Mettre à jour `README.md` avec la description réelle du projet, les commandes de vérification locales et le fonctionnement du workflow qualité ; vérification : chaque commande documentée s’exécute telle quelle.

## 5. Protection des branches

- [ ] 5.1 Activer la protection de `main` et `preprod` via `gh api` (ou l’interface GitHub) en exigeant le statut du job `quality` et en interdisant le push direct ; vérification : `gh api repos/empets/lpdv_tv/branches/main/protection` et `.../branches/preprod/protection` retournent une protection active avec `quality` requis.
- [ ] 5.2 Documenter dans `README.md` la commande de configuration de protection de branche et la procédure de bascule avertissement → bloquant ; vérification : les commandes documentées correspondent à la configuration réellement appliquée.

## 6. Nettoyage de `pubspec.yaml`

- [ ] 6.1 Relever dans `pubspec.lock` la version résolue de chaque dépendance déclarée en `any` et remplacer `any` par une contrainte semver compatible dans `pubspec.yaml` ; vérification : `flutter pub get` réussit sans modifier les versions résolues dans `pubspec.lock`.
- [ ] 6.2 Rechercher les imports des dépendances candidates dans `lib/`, `test/` et les fichiers générés, puis retirer de `pubspec.yaml` uniquement celles confirmées inutilisées ; vérification : `flutter pub get`, `flutter analyze` et `flutter test` réussissent après retrait.
- [ ] 6.3 Remplacer la description générique de `pubspec.yaml` par une description réelle du projet ; vérification : la valeur est présente et `flutter pub get` reste valide.

## 7. Vérification intégrée et bascule bloquante

- [ ] 7.1 Ouvrir une PR de test contenant volontairement un mauvais formatage, une violation de lint, un test en échec et un message de commit non conventionnel, et vérifier que chaque job échoue comme attendu ; vérification : captures ou liens vers les exécutions en échec sur la PR de test.
- [ ] 7.2 Après baseline propre, retirer le mode avertissement, rendre les étapes bloquantes et vérifier sur une PR de test qu’une violation empêche la fusion ; vérification : le bouton de fusion est bloqué tant que le check `quality` est rouge.
- [ ] 7.3 Vérifier que la configuration de branche et les workflows sont bien pris en compte sur `main` et `preprod` après fusion ; vérification : le check requis apparaît sur une nouvelle PR et le workflow se déclenche au push sur les deux branches.

## Workflow follow-up

- Archiver le change après validation de la configuration sur GitHub.
