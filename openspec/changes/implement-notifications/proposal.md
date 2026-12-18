# Proposal

## Why

L’option « Notifications » de l’écran Paramètres est actuellement inactive et affiche uniquement un message indiquant que la fonctionnalité sera disponible plus tard. L’API mobile documente déjà la consultation des notifications et leur marquage comme lues ; les rendre accessibles permet à l’utilisateur connecté de consulter ses notifications dans l’application.

## What Changes

- Ajouter une fonctionnalité de notifications in-app authentifiée, basée sur les endpoints documentés de liste, de lecture individuelle et de lecture globale.
- Remplacer le message temporaire de l’option « Notifications » dans Paramètres par l’ouverture d’un écran présentant la liste, l’état lu/non lu et l’action « Tout marquer comme lu ».
- Respecter les conventions d’architecture et de navigation déjà présentes dans le projet ; ne pas modifier la configuration des routes existantes.

## Capabilities

### New Capabilities
- `notification-center`: Consulter les notifications in-app et mettre à jour leur état de lecture depuis l’application mobile.

### Modified Capabilities

## Impact

- API mobile existante : `GET /notifications`, `POST /notifications/{id}/read` et `POST /notifications/read-all`, décrites dans `api/lpdv-mobile.openapi.json`.
- Écran Paramètres : `lib/feature/auth/presentation/page/parametres_screen.dart`.
- Nouvelle fonctionnalité Flutter organisée selon les dossiers data/domaine/presentation existants, avec injection et gestion d’état conformes aux conventions du projet.
- Aucun changement de contrat API ni de routage global prévu.
