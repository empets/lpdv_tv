# Design

## Context

Voir `proposal.md` pour la motivation et `specs/notification-center/spec.md` pour le contrat fonctionnel. L’écran Paramètres utilise actuellement `MaterialPageRoute` pour ouvrir des écrans secondaires et la notification est un placeholder. Les fonctionnalités Flutter existantes suivent des couches data, domaine et présentation, utilisent les helpers HTTP partagés et obtiennent leurs dépendances via `getIt`/`injectable`. Le client HTTP partagé applique déjà l’intercepteur d’authentification. L’OpenAPI décrit `GET /notifications?page=&perPage=`, `POST /notifications/{id}/read` et `POST /notifications/read-all`; la liste comporte `data` et des métadonnées `total`, `unread`, `page`, `perPage`.

## Goals / Non-Goals

**Goals:**
- Ajouter la lecture des réponses notification selon les champs documentés, y compris les métadonnées de pagination et les données optionnelles.
- Garder appels HTTP, contrats domaine et état de présentation séparés conformément aux fonctionnalités existantes.
- Ouvrir la page depuis l’option actuelle de Paramètres avec le mécanisme de navigation local déjà utilisé.

**Non-Goals:**
- Modifier ou remplacer le routeur global.
- Mettre en place les notifications push, les abonnements Web Push, les rappels, la newsletter ou un stockage local hors-ligne.
- Changer le contrat backend ou ajouter une dépendance externe.

## Decisions

- **Créer une fonctionnalité dédiée `notification`** : placer les modèles/services/repository et la logique de présentation dans les couches propres à cette capacité, sur le modèle de `profile` et `live`. Étendre `ProfileRemoteService` brouillerait la responsabilité de ce service et rendrait la capacité difficile à faire évoluer.
- **Réutiliser le pipeline HTTP et l’authentification existants** : les appels utilisent `AppConfig.baseUrl`, le client HTTP injecté, les helpers `getRequest`/`postRequest` et le traitement d’erreur partagé. Cela évite de dupliquer le refresh token, les headers et les mappings d’erreur.
- **Conserver la navigation existante** : remplacer le callback placeholder de `ParametresScreen` par une navigation `MaterialPageRoute` vers le nouvel écran, sans déclaration de route globale. Le nouvel écran héberge le chargement, l’affichage et les actions de lecture.
- **Utiliser les endpoints contractuels uniquement** : charger la liste paginée via `GET /notifications`, marquer une notification via `POST /notifications/{id}/read` et tout marquer via `POST /notifications/read-all`. Après succès, maintenir l’état courant cohérent ou recharger la liste pour synchroniser les éléments et `unread`.
- **Aucune dépendance externe** : les widgets et styles réutilisent Flutter et les conventions visuelles déjà présentes ; cela limite le coût de maintenance.

## Risks / Trade-offs

- [Risque] L’API renvoie des champs optionnels ou un contenu `data` spécifique à chaque notification → Mitigation : respecter les champs requis documentés, tolérer l’absence de `data` et ne pas supposer de structure fixe pour cette charge utile.
- [Risque] La réponse de marquage ne donne pas les détails de la notification → Mitigation : ne modifier que son état de lecture après succès, et recalculer/synchroniser le compteur non lu à partir de la liste connue ou d’un rechargement.
- [Risque] Une erreur peut survenir pendant une action après affichage de la liste → Mitigation : conserver l’état confirmé par le serveur et fournir un feedback d’échec sans annoncer une action réussie.

## Migration Plan

Aucune migration backend ou de données n’est prévue. Ajouter les classes de la fonctionnalité, enregistrer les dépendances via les annotations générées et régénérer le fichier injectable selon la procédure existante. En cas de régression, retirer l’accès à l’écran depuis Paramètres et les composants de la nouvelle fonctionnalité ; les endpoints et données côté serveur ne sont pas modifiés.
