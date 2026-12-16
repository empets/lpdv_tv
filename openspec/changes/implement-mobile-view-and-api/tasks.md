## 1. Créer l'écran de détail de contenu

- [x] 1.1 Créer le dossier `lib/feature/content-view/` avec les sous-dossiers `domaine`, `data`, `presentation` et vérifier que les dossiers sont présents
- [x] 1.2 Créer l'écran Flutter affichant un contenu par son `contentId` (UUID) et vérifier qu'il s'affiche sans erreur de compilation
- [x] 1.3 Ajouter la navigation vers l'écran de détail depuis l'écran de catalogue/home et vérifier que la navigation fonctionne

## 2. Implémenter l'appel API d'enregistrement de vue

- [x] 2.1 Créer le service client appelant `POST /analytics/view` avec le corps `{ contentId, sessionId }` et vérifier que le corps correspond au contrat OpenAPI
- [x] 2.2 Ajouter le header `Authorization: Bearer <accessToken>` quand une session est présente, et l'omettre sinon, et vérifier les deux chemins de code
- [x] 2.3 Gérer la réponse `{ viewed: boolean }` (HTTP 201) et les erreurs 400/429 sans bloquer l'affichage de l'écran, et vérifier le comportement en cas d'erreur

## 3. Vérification et tests

- [x] 3.1 Exécuter l'analyse statique Flutter (`flutter analyze`) et vérifier l'absence d'erreurs liés à l'écran et au service
- [x] 3.2 Lancer les tests unitaires du service d'enregistrement de vue et vérifier qu'ils passent
- [x] 3.3 Vérifier manuellement qu'en ouvrant l'écran de détail d'un contenu existant, une vue est enregistrée via `POST /analytics/view`
