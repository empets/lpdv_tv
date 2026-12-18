# Tasks

## 1. Modèles et accès API

- [x] 1.1 Créer les entités de notification et de pagination, ainsi que leurs modèles de parsing conformes aux champs OpenAPI (dont `data` optionnel), et vérifier les conversions avec des tests unitaires couvrant réponse valide et champs optionnels.
- [x] 1.2 Ajouter le service distant et les méthodes repository pour la liste paginée, le marquage individuel et le marquage global avec les helpers HTTP partagés ; vérifier les endpoints, paramètres, méthodes et parsing via des tests HTTP unitaires.
- [x] 1.3 Implémenter les use cases et les mappings d’erreurs du repository, et vérifier succès et échec avec des tests unitaires.

## 2. Présentation et intégration Paramètres

- [x] 2.1 Créer le contrôleur d’état de présentation (chargement, pagination, erreurs, action individuelle et globale) et vérifier les états de succès/échec avec des tests unitaires.
- [x] 2.2 Créer l’écran Notifications avec états chargement, erreur relançable, liste vide et liste renseignée ; afficher contenu, date, type, état lu/non lu et compteur ; vérifier ces états par tests de widget.
- [x] 2.3 Relier l’option Notifications de `parametres_screen.dart` à l’écran via le mécanisme de navigation local existant, sans modifier le routeur global, et vérifier l’ouverture par un test de widget ou d’intégration.
- [x] 2.4 Enregistrer les dépendances injectable et régénérer les déclarations générées nécessaires ; vérifier avec la commande de génération du projet et `flutter analyze`.

## 3. Vérification intégrée

- [x] 3.1 Exécuter les tests ciblés de la fonctionnalité Notifications et vérifier que consultation, lecture individuelle, lecture globale et erreurs répondent aux scénarios de `specs/notification-center/spec.md`.
- [x] 3.2 Exécuter `flutter analyze` sur le projet et corriger toute régression liée à l’intégration des notifications.
