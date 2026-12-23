# Spec Delta — theme-preference

## Purpose

Définit le choix du thème clair, sombre ou système par l'utilisateur, sa persistance entre les lancements et son application immédiate à toute l'application.

## ADDED Requirements

### Requirement: Le thème par défaut suit le système

En l'absence de préférence enregistrée, l'application SHALL utiliser le thème du système d'exploitation et SHALL basculer entre clair et sombre lorsque celui-ci change.

#### Scenario: Premier lancement sans préférence

- **WHEN** l'application démarre sans préférence de thème enregistrée
- **THEN** elle utilise le thème du système et affiche le thème clair si le système est en clair, ou le thème sombre s'il est en sombre

#### Scenario: Changement du thème système en mode Système

- **WHEN** le mode Système est actif et le thème du système d'exploitation change
- **THEN** l'application applique immédiatement le thème clair ou sombre correspondant

### Requirement: L'utilisateur peut choisir le thème depuis Compte

L'écran Compte SHALL proposer une action « Thème » dans la section « Préférences » ouvrant un sélecteur avec les choix « Système », « Clair » et « Sombre ». Le choix actif SHALL être identifiable et l'action SHALL indiquer le mode courant.

#### Scenario: Ouverture du sélecteur de thème

- **WHEN** l'utilisateur tape sur l'action « Thème » de l'écran Compte
- **THEN** un sélecteur s'ouvre avec les options « Système », « Clair » et « Sombre »
- **AND** l'option correspondant au mode actif est signalée comme sélectionnée

#### Scenario: Affichage du mode courant

- **WHEN** l'écran Compte est affiché
- **THEN** l'action « Thème » affiche le mode courant (« Système », « Clair » ou « Sombre »)

#### Scenario: Choix du mode clair

- **WHEN** l'utilisateur sélectionne « Clair » dans le sélecteur
- **THEN** le mode de thème devient « Clair » et le sélecteur se ferme

#### Scenario: Choix du mode sombre

- **WHEN** l'utilisateur sélectionne « Sombre » dans le sélecteur
- **THEN** le mode de thème devient « Sombre » et le sélecteur se ferme

#### Scenario: Choix du mode Système

- **WHEN** l'utilisateur sélectionne « Système » dans le sélecteur
- **THEN** le mode de thème devient « Système » et le sélecteur se ferme

### Requirement: Le choix du thème est persisté et restauré

L'application SHALL enregistrer localement le mode choisi et SHALL le restaurer au lancement suivant. Une valeur absente, illisible ou inconnue SHALL être traitée comme le mode Système.

#### Scenario: Persistance d'un choix

- **WHEN** l'utilisateur choisit un mode de thème
- **THEN** ce mode est enregistré localement

#### Scenario: Restauration au démarrage

- **WHEN** l'application démarre avec un mode « Sombre » enregistré
- **THEN** l'application démarre en mode « Sombre » sans intervention de l'utilisateur

#### Scenario: Préférence invalide ou illisible

- **WHEN** la préférence enregistrée est absente, illisible ou ne correspond à aucun mode connu
- **THEN** l'application utilise le mode Système sans erreur visible

### Requirement: Le changement de thème s'applique immédiatement partout

Lorsqu'un mode de thème est sélectionné, l'application SHALL mettre à jour le thème de tous les écrans, routes, dialogues et feuilles modales sans redémarrage ni perte de l'écran courant.

#### Scenario: Bascule immédiate depuis Compte

- **WHEN** l'utilisateur sélectionne « Sombre » ou « Clair » depuis l'écran Compte
- **THEN** l'écran Compte et toute l'application affichent immédiatement le thème choisi sans redémarrage
- **AND** l'utilisateur reste sur l'écran Compte

#### Scenario: Thème conservé en naviguant

- **WHEN** l'utilisateur choisit un mode puis navigue vers un autre écran ou ouvre un dialogue
- **THEN** le mode choisi reste appliqué à tous les écrans et dialogues ouverts
