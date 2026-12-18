# Proposal

## Why

Le projet n’a aucun contrôle automatisé sur GitHub : aucune vérification de format, de lint ou de tests n’est exécutée sur les pull requests, alors que le dépôt accumule des dépendances non contraintes (`any`), des fichiers générés volumineux et des messages de commit peu explicites. Mettre en place un garde-fou CI et durcir les règles de lint permet de bloquer les mauvaises pratiques avant qu’elles n’entrent dans `main` et `preprod`.

## What Changes

- Ajouter un workflow GitHub Actions `quality-gate` déclenché sur les pull requests et les push vers `main` et `preprod`, exécutant le formatage, l’analyse statique et les tests.
- Durcir `analysis_options.yaml` avec `very_good_analysis` (déjà présent dans les `dev_dependencies`) et exclure les fichiers générés de l’analyse.
- Démarrer le workflow en mode non bloquant (avertissement), puis le rendre bloquant une fois la baseline corrigée.
- Ajouter un modèle de pull request et un contrôle des messages de commit (conventional commits) sur les PR.
- Documenter la protection des branches `main` et `preprod` (étape `gh api`/manuelle, non versionnable).
- Nettoyer `pubspec.yaml` : remplacer les dépendances `any` par des contraintes semver, retirer les dépendances non utilisées après vérification, et mettre à jour la description/README du projet.

## Capabilities

### New Capabilities
- `ci-quality-gate`: Vérifications automatiques de qualité (formatage, analyse statique, tests, convention de commit) exécutées sur les pull requests et les branches principales.

### Modified Capabilities

## Impact

- `.github/workflows/ci.yml`, `.github/workflows/commitlint.yml`, `.github/pull_request_template.md` (nouveaux).
- `analysis_options.yaml` (inclusion de `very_good_analysis` et exclusions des fichiers générés).
- `pubspec.yaml` et `pubspec.lock` (contraintes de versions, retrait de dépendances inutilisées).
- `README.md` (description réelle du projet et procédure qualité).
- Configuration GitHub du dépôt `empets/lpdv_tv` (protection des branches `main` et `preprod`), hors fichiers versionnés.
- Aucun changement d’API ni de comportement applicatif.
