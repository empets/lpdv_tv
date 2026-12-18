# Design

## Context

Voir `proposal.md` – Why et `specs/ci-quality-gate/spec.md` pour le contrat. Le projet est une application Flutter (Dart SDK `^3.11.4`, channel stable) sans dossier `.github/`. `very_good_analysis` est déjà dans `dev_dependencies` mais `analysis_options.yaml` inclut uniquement `flutter_lints` avec les règles par défaut. 56 fichiers générés (`*.freezed.dart`, `*.g.dart`, `*.config.dart`) sont versionnés et ne doivent pas polluer l’analyse. `pubspec.yaml` contient plusieurs dépendances en `any` et des paquets sans import détecté dans `lib/`. Les branches distantes sont `main` et `preprod` ; le dépôt distant est `empets/lpdv_tv`.

## Goals / Non-Goals

**Goals:**
- Un seul workflow principal `quality-gate` sur `ubuntu-latest` avec Flutter stable et cache.
- Formatage, analyse et tests bloquants à terme, avec une phase d’avertissement documentée.
- Lint plus strict via `very_good_analysis` sans bruit provenant des fichiers générés.
- Convention de commit vérifiée côté PR.
- `pubspec.yaml` plus propre et reproductible.

**Non-Goals:**
- Modifier le code applicatif ou corriger les violations de lint existantes au-delà de ce qui est nécessaire pour rendre la CI verte.
- Ajouter un build APK/AAB ou une publication de release dans le workflow.
- Changer la structure des features ou renommer les dossiers existants (`domaine`, etc.).
- Automatiser la protection de branche depuis un fichier versionné (impossible sur GitHub).

## Decisions

- **Workflow unique `ci.yml` avec jobs séparés** : un job `quality` (format, analyze, test) et un job `commitlint`. Le statut du job `quality` sert de check requis pour la protection de branche. Alternative rejetée : workflows multiples, plus difficile à marquer comme requis et plus verbeux.
- **Flutter via `subosito/flutter-action@v2`** avec `channel: stable` et `cache: true` : évite de fixer une révision inconnue aujourd’hui ; pourra être épinglé à une version précise dans une tâche ultérieure si la reproductibilité l’exige.
- **Mode avertissement par bascule explicite** : un paramètre de workflow (`continue-on-error` ou variable d’environnement) permet de lancer les étapes en avertissement. Une fois la baseline propre, retirer ce mode et passer les étapes en bloquant. Alternative rejetée : laisser la CI rouge dès le premier jour, ce qui pousse l’équipe à ignorer les échecs.
- **Formatage ciblé sur `lib` et `test`** avec `dart format --output=none --set-exit-if-changed lib test`, et exclusions des fichiers générés gérées par le `dart format` (il ignore `.dart_tool` mais pas les fichiers générés ; on filtre la liste des fichiers ou on exclut via une étape de sélection). Alternative rejetée : formater tout le dépôt, qui toucherait les 56 fichiers générés.
- **Analyse stricte** : `analysis_options.yaml` inclut `very_good_analysis/analysis_options.yaml` et exclut `lib/gen/**`, `**/*.freezed.dart`, `**/*.g.dart`, `**/*.config.dart` en plus des dossiers de plateforme. Alternative rejetée : ajouter des règles à la main dans `flutter_lints`, plus maintenable mais moins complet.
- **Commitlint via action dédiée** (ex. `wagoid/commitlint-github-action`) sur les PR, avec configuration `@commitlint/config-conventional` ou un fichier de règles minimal. Alternative rejetée : script bash maison, moins standard et plus fragile.
- **Nettoyage `pubspec.yaml`** : remplacer chaque `any` par la contrainte de la version résolue actuelle (lue dans `pubspec.lock`) afin de ne pas changer le comportement, puis retirer uniquement les dépendances confirmées inutilisées par recherche d’imports dans `lib/`, `test/` et les fichiers générés, avec `flutter pub get` et `flutter test` comme vérification. Alternative rejetée : retirer toutes les dépendances non importées d’un coup, risqué pour les plugins natifs/configurations de plateforme.

## Risks / Trade-offs

- [Risque] La baseline comporte déjà de nombreuses violations avec `very_good_analysis` (fichiers longs, `ignore`, `dynamic`). → Mitigation : déployer d’abord en mode avertissement, traiter les violations par lots, puis activer le blocage.
- [Risque] Le premier `flutter analyze` n’a pas pu être exécuté localement (timeout) pour connaître le nombre d’erreurs. → Mitigation : ajouter une tâche dédiée pour lancer l’analyse localement et consigner la baseline avant de rendre le check bloquant.
- [Risque] Retirer une dépendance `any` pourrait casser un plugin utilisé indirectement par une configuration de plateforme. → Mitigation : vérifier chaque retrait par `flutter pub get`, `flutter analyze` et `flutter test`, et conserver les dépendances de plugins référencées dans les fichiers natifs.
- [Risque] La protection de branche n’est pas versionnée et peut être oubliée. → Mitigation : documenter la commande `gh api` dans `tasks.md` et le README, et vérifier l’état des branches après activation.
- [Risque] `dart format` peut reformater du code existant non conforme et créer un diff volumineux. → Mitigation : consacrer un commit dédié au formatage avant d’activer le check bloquant.
