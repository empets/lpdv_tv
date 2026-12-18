# Spec Delta

## Purpose

Informer l'utilisateur au lancement de l'application qu'une nouvelle fonctionnalité est disponible, avec un affichage dismissable si elle est optionnelle et un blocage complet de l'application si elle est requise, sans jamais bloquer l'utilisateur en cas d'erreur.

## ADDED Requirements

### Requirement: Vérification au lancement

Le système SHALL vérifier au lancement de l'application, auprès d'une source distante, si une nouvelle fonctionnalité est disponible, et SHALL obtenir pour chaque fonctionnalité un identifiant, un titre, une description et un caractère requis ou non.

#### Scenario: Aucune nouvelle fonctionnalité
- **WHEN** l'application démarre et la source distante indique qu'aucune nouvelle fonctionnalité n'est disponible
- **THEN** rien ne s'affiche et l'utilisateur accède normalement à l'application

#### Scenario: Nouvelle fonctionnalité disponible
- **WHEN** l'application démarre et la source distante retourne une fonctionnalité non encore vue par l'utilisateur
- **THEN** le système affiche l'information selon son caractère requis ou non

### Requirement: Affichage non requis dismissable

Le système SHALL afficher, pour une nouvelle fonctionnalité non requise, un dialog ou bottom sheet dismissable présentant le titre et la description, avec une action « Découvrir » et une action « Plus tard ».

#### Scenario: Fermeture par « Plus tard »
- **WHEN** l'utilisateur appuie sur « Plus tard »
- **THEN** l'affichage se ferme et l'utilisateur retrouve l'usage normal de l'application

#### Scenario: Fermeture par « Découvrir »
- **WHEN** l'utilisateur appuie sur « Découvrir »
- **THEN** l'affichage se ferme et l'utilisateur retrouve l'usage normal de l'application

#### Scenario: Fermeture hors du dialog
- **WHEN** l'utilisateur ferme l'affichage dismissable par un geste extérieur (tap hors du dialog ou retour système)
- **THEN** l'affichage se ferme sans bloquer l'application

### Requirement: Mémorisation de la vue

Le système SHALL mémoriser localement et durablement qu'une fonctionnalité a été vue ou ignorée, et SHALL ne plus jamais réafficher cette fonctionnalité lors des lancements suivants.

#### Scenario: Info déjà vue non réaffichée
- **WHEN** l'application redémarre alors que la fonctionnalité a déjà été vue ou ignorée
- **THEN** rien ne s'affiche pour cette fonctionnalité

#### Scenario: Nouvelle fonctionnalité distincte
- **WHEN** la source distante retourne une fonctionnalité dont l'identifiant n'a jamais été vu
- **THEN** l'information s'affiche même si une autre fonctionnalité a déjà été vue par le passé

### Requirement: Affichage requis bloquant

Le système SHALL afficher, pour une nouvelle fonctionnalité requise, un écran ou dialog bloquant non dismissable, avec le retour système désactivé et un unique bouton d'action (« Mettre à jour » / « Continuer »), et SHALL rendre le reste de l'application inaccessible tant que l'action n'est pas effectuée.

#### Scenario: Blocage de l'application
- **WHEN** une fonctionnalité requise non encore traitée est annoncée au lancement
- **THEN** l'affichage bloquant apparaît et aucune autre partie de l'application n'est accessible

#### Scenario: Retour système sans effet
- **WHEN** l'utilisateur actionne le retour système pendant l'affichage bloquant
- **THEN** l'affichage reste visible et l'application reste bloquée

#### Scenario: Action effectuée
- **WHEN** l'utilisateur appuie sur l'unique bouton d'action de l'affichage bloquant
- **THEN** l'affichage disparaît, l'action est mémorisée et l'utilisateur accède normalement à l'application

#### Scenario: Fonctionnalité requise déjà traitée
- **WHEN** l'application redémarre alors que l'action d'une fonctionnalité requise a déjà été effectuée
- **THEN** aucun blocage ne se produit

### Requirement: Fail-open en cas d'erreur

Le système SHALL ne jamais bloquer ni interrompre l'utilisateur en cas d'erreur réseau, de réponse invalide ou d'échec de la vérification.

#### Scenario: Erreur réseau au lancement
- **WHEN** la vérification échoue pour cause de réseau indisponible ou de timeout
- **THEN** rien ne s'affiche et l'utilisateur accède normalement à l'application

#### Scenario: Réponse invalide
- **WHEN** la source distante retourne une réponse illisible ou malformée
- **THEN** rien ne s'affiche et l'utilisateur accède normalement à l'application