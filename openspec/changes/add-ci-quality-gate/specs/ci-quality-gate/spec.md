# Spec Delta

## Purpose

Garantit que chaque modification proposée au dépôt respecte les règles de formatage, d’analyse statique, de tests et de convention de commit avant d’être fusionnée dans les branches principales.

## ADDED Requirements

### Requirement: Vérifications de qualité sur pull request
Le dépôt SHALL exécuter automatiquement un ensemble de vérifications de qualité à chaque ouverture ou mise à jour d’une pull request, et SHALL exposer leur résultat dans la pull request.

#### Scenario: Pull request conforme
- **WHEN** une pull request est ouverte ou mise à jour et que le formatage, l’analyse statique et les tests réussissent
- **THEN** le statut de la vérification de qualité est signalé comme réussi sur la pull request

#### Scenario: Pull request non conforme
- **WHEN** une pull request contient un fichier mal formaté, une erreur d’analyse statique ou un test en échec
- **THEN** le statut de la vérification de qualité est signalé comme échoué et le détail de l’étape en échec est visible dans les logs du workflow

### Requirement: Vérifications de qualité sur les branches principales
Le dépôt SHALL exécuter les mêmes vérifications de qualité à chaque push sur les branches `main` et `preprod`.

#### Scenario: Push sur main ou preprod
- **WHEN** un commit est poussé sur `main` ou `preprod`
- **THEN** le workflow de qualité est déclenché et son résultat est associé au commit

### Requirement: Périmètre des fichiers analysés
Les vérifications de formatage et d’analyse statique SHALL ignorer les fichiers générés automatiquement (`*.freezed.dart`, `*.g.dart`, `*.config.dart`, `lib/gen/**`) et les dossiers de plateforme (`android`, `ios`, `web`, `windows`, `macos`, `linux`).

#### Scenario: Fichier généré non conforme
- **WHEN** un fichier généré contient du code qui ne respecte pas les règles de lint ou de formatage
- **THEN** ce fichier n’est pas pris en compte dans le résultat des vérifications


### Requirement: Convention de message de commit
Le dépôt SHALL vérifier sur chaque pull request que les messages de commit respectent la convention Conventional Commits et SHALL signaler les messages non conformes dans la pull request.

#### Scenario: Commit non conforme
- **WHEN** une pull request contient un commit dont le message ne respecte pas la convention Conventional Commits
- **THEN** la vérification de convention de commit échoue et indique le ou les messages fautifs

### Requirement: Déploiement progressif du caractère bloquant
Le workflow de qualité SHALL pouvoir fonctionner en mode avertissement (échec signalé sans bloquer la fusion) puis en mode bloquant, et la protection des branches `main` et `preprod` SHALL exiger le succès du check de qualité lorsque le mode bloquant est activé.

#### Scenario: Mode avertissement
- **WHEN** le workflow est configuré en mode avertissement et qu’une vérification échoue
- **THEN** l’échec reste visible sur la pull request sans empêcher la fusion

#### Scenario: Mode bloquant
- **WHEN** le mode bloquant est activé et que la vérification de qualité échoue sur une pull request
- **THEN** la fusion dans `main` ou `preprod` est empêchée tant que la vérification n’est pas réussie
