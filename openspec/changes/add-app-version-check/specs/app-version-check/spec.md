# Spec Delta — app-version-check

## Purpose

Contrôler au lancement la version installée par rapport à une politique distante publiée dans Firebase : informer l'utilisateur d'une mise à jour facultative disponible, imposer un écran bloquant lorsque la mise à jour est obligatoire, mémoriser le report d'une version facultative et ne jamais bloquer en cas d'erreur.

## ADDED Requirements

### Requirement: Comparaison de la version installée

Le système SHALL comparer au lancement la version installée aux versions publiées par la source distante, en comparant les numéros de version par ordre numérique et non par ordre alphabétique.

#### Scenario: Version installée inférieure à la version minimale obligatoire

- **WHEN** la version installée est `1.2.0` et la version minimale obligatoire distante est `1.3.0`
- **THEN** le système considère la version installée comme obsolète

#### Scenario: Version installée égale à la version minimale obligatoire

- **WHEN** la version installée est `1.3.0` et la version minimale obligatoire distante est `1.3.0`
- **THEN** le système ne considère pas la version installée comme obsolète

#### Scenario: Version installée supérieure à la version minimale obligatoire

- **WHEN** la version installée est `1.4.2` et la version minimale obligatoire distante est `1.3.0`
- **THEN** le système ne considère pas la version installée comme obsolète

#### Scenario: Comparaison numérique

- **WHEN** la version installée est `1.10.0` et la version minimale obligatoire distante est `1.9.0`
- **THEN** le système considère la version installée comme à jour

### Requirement: Détermination du type de mise à jour

Le système SHALL déterminer au lancement si la version installée nécessite une mise à jour obligatoire, une mise à jour facultative, ou aucune action, à partir de la politique distante.

#### Scenario: Mise à jour obligatoire

- **WHEN** la politique distante indique que la mise à jour est requise et que la version installée est inférieure à la version minimale obligatoire
- **THEN** le système classe la situation en mise à jour obligatoire

#### Scenario: Mise à jour facultative

- **WHEN** la politique distante n'impose pas de mise à jour et que la version installée est inférieure à la version la plus récente publiée
- **THEN** le système classe la situation en mise à jour facultative

#### Scenario: Aucune action lorsque la version est à jour

- **WHEN** la version installée est égale ou supérieure à la version la plus récente publiée et qu'aucun blocage n'est exigé
- **THEN** le système ne classe la situation ni en obligatoire ni en facultative

#### Scenario: Priorité de la mise à jour obligatoire

- **WHEN** la version installée est inférieure à la version minimale obligatoire et qu'une version plus récente est également publiée
- **THEN** le système classe la situation en mise à jour obligatoire, prioritaire sur la notification facultative

#### Scenario: Version facultative absente ou illisible

- **WHEN** la politique distante n'impose pas de mise à jour et que la version la plus récente est absente ou illisible
- **THEN** le système n'affiche aucune notification facultative et ne bloque pas l'application

### Requirement: Blocage sous la version minimale

Le système SHALL afficher, pour une version installée inférieure à la version minimale obligatoire lorsque la mise à jour est exigée, un écran bloquant non fermable, avec le retour système désactivé et un unique bouton d'action « Mettre à jour », et SHALL rendre le reste de l'application inaccessible tant que l'action n'est pas effectuée.

#### Scenario: Application obsolète au lancement

- **WHEN** l'application démarre avec une version installée inférieure à la version minimale obligatoire distante et que la mise à jour est exigée
- **THEN** l'écran bloquant apparaît et aucune autre partie de l'application n'est accessible

#### Scenario: Retour système sans effet

- **WHEN** l'utilisateur actionne le retour système pendant l'écran bloquant
- **THEN** l'écran reste visible et l'application reste bloquée

#### Scenario: Action « Mettre à jour » sur l'écran bloquant

- **WHEN** l'utilisateur appuie sur le bouton « Mettre à jour » de l'écran bloquant
- **THEN** le système ouvre la page de l'application sur le store de l'appareil

#### Scenario: Blocage maintenu après retour du store

- **WHEN** l'utilisateur revient de l'application du store sans avoir installé la nouvelle version
- **THEN** l'écran bloquant est toujours affiché

#### Scenario: Version à jour après mise à jour

- **WHEN** l'application redémarre avec une version installée égale ou supérieure à la version minimale obligatoire
- **THEN** aucun blocage ne se produit

### Requirement: Notification de mise à jour facultative

Lorsque la situation est une mise à jour facultative, le système SHALL afficher au lancement un dialogue dismissible indiquant qu'une nouvelle version est disponible, avec les actions « Plus tard » et « Mettre à jour ».

#### Scenario: Affichage de la notification facultative

- **WHEN** l'application démarre avec une mise à jour facultative disponible
- **THEN** un dialogue « Mise à jour disponible » s'affiche avec le message associé et les actions « Plus tard » et « Mettre à jour »

#### Scenario: Report avec « Plus tard »

- **WHEN** l'utilisateur appuie sur « Plus tard » dans la notification facultative
- **THEN** le dialogue se ferme et l'utilisateur retrouve l'usage normal de l'application sans être bloqué

#### Scenario: Action « Mettre à jour » sur la notification

- **WHEN** l'utilisateur appuie sur « Mettre à jour » dans la notification facultative
- **THEN** le système ouvre la page de l'application sur le store de l'appareil et ferme le dialogue

#### Scenario: Fermeture par retour ou tap extérieur

- **WHEN** l'utilisateur ferme la notification facultative par le retour système ou un tap en dehors du dialogue
- **THEN** le dialogue se ferme sans bloquer l'application

### Requirement: Mémorisation du report d'une version facultative

Le système SHALL mémoriser localement le report ou la fermeture d'une notification facultative pour la version concernée et SHALL ne plus réafficher cette notification pour la même version, tout en la réaffichant lorsqu'une version plus récente est publiée.

#### Scenario: Version facultative déjà reportée

- **WHEN** l'application redémarre et que la notification facultative a déjà été reportée pour la version la plus récente publiée
- **THEN** la notification facultative n'est pas réaffichée pour cette version

#### Scenario: Nouvelle version plus récente

- **WHEN** une version plus récente que celle déjà reportée est publiée et que la version installée reste inférieure
- **THEN** la notification facultative est réaffichée au lancement

#### Scenario: Mise à jour obligatoire après un report

- **WHEN** une mise à jour obligatoire est publiée après qu'une version facultative a été reportée
- **THEN** l'écran bloquant s'affiche malgré le report précédent

### Requirement: Aucun affichage lorsque la version est à jour

Le système SHALL ne rien afficher lorsque la version installée est égale ou supérieure à la version la plus récente publiée et qu'aucun blocage n'est exigé.

#### Scenario: Version à jour au lancement

- **WHEN** l'application démarre avec une version installée égale ou supérieure à la version la plus récente distante
- **THEN** rien ne s'affiche et l'utilisateur accède normalement à l'application

### Requirement: Mise à jour non exigée sans blocage

Lorsque la source distante n'exige pas de mise à jour, le système SHALL ne jamais afficher l'écran bloquant ; il SHALL uniquement afficher la notification facultative si une version plus récente est publiée et non encore reportée.

#### Scenario: Mise à jour non exigée avec version plus récente

- **WHEN** la source distante n'exige pas de mise à jour mais publie une version plus récente que la version installée
- **THEN** la notification facultative est affichée et aucun écran bloquant n'apparaît

#### Scenario: Mise à jour non exigée sans version plus récente

- **WHEN** la source distante n'exige pas de mise à jour et ne publie aucune version plus récente que la version installée
- **THEN** rien ne s'affiche et l'utilisateur accède normalement à l'application

### Requirement: Fail-open en cas d'erreur

Le système SHALL ne jamais bloquer ni interrompre l'utilisateur en cas d'erreur réseau, de nœud absent, de valeur illisible ou d'échec de la lecture de la version installée.

#### Scenario: Erreur réseau au lancement

- **WHEN** la lecture de la politique de version échoue pour cause de réseau indisponible ou de timeout
- **THEN** rien ne s'affiche et l'utilisateur accède normalement à l'application

#### Scenario: Politique de version absente

- **WHEN** le nœud distant est absent ou vide
- **THEN** rien ne s'affiche et l'utilisateur accède normalement à l'application

#### Scenario: Valeur de version illisible

- **WHEN** une version requise ou la version la plus récente est illisible
- **THEN** la valeur illisible est ignorée, rien ne s'affiche pour ce cas et l'utilisateur accède normalement à l'application

#### Scenario: Version installée illisible

- **WHEN** la version installée de l'application ne peut pas être lue ou n'est pas un numéro de version valide
- **THEN** rien ne s'affiche et l'utilisateur accède normalement à l'application

#### Scenario: Échec de lecture du report local

- **WHEN** la lecture ou l'écriture du report local échoue
- **THEN** l'application reste utilisable et la notification ou le blocage suit la politique distante sans erreur visible

### Requirement: Ouverture du store impossible

Le système SHALL conserver l'écran bloquant lorsque la page du store ne peut pas être ouverte depuis celui-ci, et SHALL fermer la notification facultative sans bloquer l'application lorsque l'ouverture échoue depuis cette notification.

#### Scenario: Aucune application de store depuis l'écran bloquant

- **WHEN** l'utilisateur appuie sur « Mettre à jour » de l'écran bloquant et aucune application de store ne peut ouvrir le lien
- **THEN** l'écran bloquant reste affiché et le bouton « Mettre à jour » reste utilisable

#### Scenario: Store indisponible depuis la notification facultative

- **WHEN** l'utilisateur appuie sur « Mettre à jour » de la notification facultative et que le store ne peut pas être ouvert
- **THEN** la notification se ferme et l'application reste accessible sans erreur bloquante
