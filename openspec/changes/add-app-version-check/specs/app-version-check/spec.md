# Spec Delta

## Purpose

Contrôler au lancement que la version installée de l'application atteint la version minimale imposée à distance, bloquer l'application sinon en orientant l'utilisateur vers le store, et ne jamais bloquer en cas d'erreur.

## ADDED Requirements

### Requirement: Comparaison de la version installée

Le système SHALL comparer au lancement de l'application la version installée à une version minimale publiée par une source distante, en comparant les numéros de version par ordre numérique et non par ordre alphabétique.

#### Scenario: Version installée inférieure à la version minimale

- **WHEN** la version installée est `1.2.0` et la version minimale distante est `1.3.0`
- **THEN** le système considère la version installée comme obsolète

#### Scenario: Version installée égale à la version minimale

- **WHEN** la version installée est `1.3.0` et la version minimale distante est `1.3.0`
- **THEN** le système considère la version installée comme à jour

#### Scenario: Version installée supérieure à la version minimale

- **WHEN** la version installée est `1.4.2` et la version minimale distante est `1.3.0`
- **THEN** le système considère la version installée comme à jour

#### Scenario: Comparaison numérique

- **WHEN** la version installée est `1.10.0` et la version minimale distante est `1.9.0`
- **THEN** le système considère la version installée comme à jour

### Requirement: Blocage sous la version minimale

Le système SHALL afficher, pour une version installée inférieure à la version minimale, un écran bloquant non fermable, avec le retour système désactivé et un unique bouton d'action « Mettre à jour », et SHALL rendre le reste de l'application inaccessible tant que l'action n'est pas effectuée.

#### Scenario: Application obsolète au lancement

- **WHEN** l'application démarre avec une version installée inférieure à la version minimale distante
- **THEN** l'écran bloquant apparaît et aucune autre partie de l'application n'est accessible

#### Scenario: Retour système sans effet

- **WHEN** l'utilisateur actionne le retour système pendant l'écran bloquant
- **THEN** l'écran reste visible et l'application reste bloquée

#### Scenario: Action « Mettre à jour »

- **WHEN** l'utilisateur appuie sur le bouton « Mettre à jour »
- **THEN** le système ouvre la page de l'application sur le store de l'appareil

#### Scenario: Blocage maintenu après retour du store

- **WHEN** l'utilisateur revient de l'application du store sans avoir installé la nouvelle version
- **THEN** l'écran bloquant est toujours affiché

#### Scenario: Version à jour après mise à jour

- **WHEN** l'application redémarre avec une version installée égale ou supérieure à la version minimale
- **THEN** aucun blocage ne se produit

### Requirement: Aucun affichage lorsque la version est à jour

Le système SHALL ne rien afficher lorsque la version installée est égale ou supérieure à la version minimale.

#### Scenario: Version à jour au lancement

- **WHEN** l'application démarre avec une version installée égale ou supérieure à la version minimale distante
- **THEN** rien ne s'affiche et l'utilisateur accède normalement à l'application

### Requirement: Aucun blocage lorsque la mise à jour n'est pas exigée

Le système SHALL ne rien afficher lorsque la source distante n'exige pas de mise à jour.

#### Scenario: Mise à jour non exigée

- **WHEN** la source distante indique que la mise à jour n'est pas exigée
- **THEN** rien ne s'affiche et l'utilisateur accède normalement à l'application, même si la version installée est inférieure à la version minimale publiée

### Requirement: Fail-open en cas d'erreur

Le système SHALL ne jamais bloquer ni interrompre l'utilisateur en cas d'erreur réseau, d'absence de version minimale dans la source distante, de valeur illisible ou d'échec de la lecture de la version installée.

#### Scenario: Erreur réseau au lancement

- **WHEN** la lecture de la version minimale échoue pour cause de réseau indisponible ou de timeout
- **THEN** rien ne s'affiche et l'utilisateur accède normalement à l'application

#### Scenario: Version minimale absente

- **WHEN** la source distante ne contient aucune version minimale
- **THEN** rien ne s'affiche et l'utilisateur accède normalement à l'application

#### Scenario: Version minimale illisible

- **WHEN** la source distante retourne une valeur qui n'est pas un numéro de version valide
- **THEN** rien ne s'affiche et l'utilisateur accède normalement à l'application

#### Scenario: Version installée illisible

- **WHEN** la version installée de l'application ne peut pas être lue ou n'est pas un numéro de version valide
- **THEN** rien ne s'affiche et l'utilisateur accède normalement à l'application

### Requirement: Ouverture du store impossible

Le système SHALL conserver l'écran bloquant lorsque la page du store ne peut pas être ouverte, et SHALL permettre à l'utilisateur de réessayer.

#### Scenario: Aucune application de store sur l'appareil

- **WHEN** l'utilisateur appuie sur « Mettre à jour » et aucune application de store ne peut ouvrir le lien
- **THEN** l'écran bloquant reste affiché et le bouton « Mettre à jour » reste utilisable
