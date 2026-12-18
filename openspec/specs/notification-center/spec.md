# notification-center

## Purpose

Permet aux utilisateurs authentifiés de consulter leurs notifications in-app et de suivre ou mettre à jour leur état de lecture depuis l’application mobile.

## Requirements

### Requirement: Consultation des notifications in-app

Le système SHALL présenter les notifications de l’utilisateur connecté depuis l’API, avec leur contenu, leur date, leur état de lecture et les informations de pagination disponibles.

#### Scenario: Liste de notifications chargée

- **WHEN** l’utilisateur connecté ouvre Notifications
- **THEN** le système récupère les données de `GET /notifications` avec les paramètres de pagination pris en charge
- **AND** affiche pour chaque élément son titre, son message, son type, sa date et son état lu ou non lu
- **AND** expose le nombre de notifications non lues fourni par les métadonnées de réponse

#### Scenario: Aucune notification

- **WHEN** l’API retourne une liste vide
- **THEN** le système affiche un état vide explicite sans présenter d’élément fictif

#### Scenario: Échec de chargement

- **WHEN** le chargement échoue pour une erreur réseau ou une réponse API en erreur
- **THEN** le système affiche un retour d’erreur compréhensible et permet de relancer le chargement

### Requirement: Marquage individuel comme lu

Le système SHALL permettre de marquer comme lue une notification non lue au moyen de l’API authentifiée `POST /notifications/{id}/read`.

#### Scenario: Notification marquée comme lue

- **WHEN** l’utilisateur marque une notification non lue comme lue et que l’API confirme l’action
- **THEN** le système affiche cette notification comme lue et actualise le nombre de notifications non lues

#### Scenario: Échec du marquage individuel

- **WHEN** l’API échoue lors du marquage d’une notification
- **THEN** le système conserve un état cohérent avec le résultat serveur et informe l’utilisateur de l’échec

### Requirement: Marquage global comme lu

Le système SHALL proposer le marquage de toutes les notifications comme lues au moyen de l’API authentifiée `POST /notifications/read-all`.

#### Scenario: Toutes les notifications marquées comme lues

- **WHEN** l’utilisateur demande de tout marquer comme lu et que l’API confirme l’action
- **THEN** le système présente les notifications comme lues et actualise le nombre de notifications non lues à zéro

#### Scenario: Échec du marquage global

- **WHEN** l’API échoue lors du marquage global
- **THEN** le système informe l’utilisateur de l’échec et ne confirme pas à tort que toutes les notifications sont lues

### Requirement: Accès aux notifications depuis Paramètres

Le système SHALL permettre d’ouvrir l’écran Notifications depuis l’option correspondante de l’écran Paramètres en conservant le mécanisme de navigation déjà utilisé par l’application.

#### Scenario: Ouverture depuis Paramètres

- **WHEN** l’utilisateur appuie sur l’option « Notifications » dans Paramètres
- **THEN** l’écran Notifications s’ouvre dans l’application sans remplacer ni reconfigurer le routage existant
