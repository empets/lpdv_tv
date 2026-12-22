# Proposal — contents-catalog-search

## Why

La page publique https://laparoledevie.tv/contents expose un catalogue complet de contenus (vidéos, audios, articles) avec filtres par type, tris (récents, plus vus, titre), pagination et une recherche globale. L'application mobile Flutter ne dispose aujourd'hui que de sections de l'accueil (`GET /contents?sort=popular`) et d'un écran de détail ; il n'existe ni écran catalogue dédié, ni recherche exploitable. L'API mobile (`api/lpdv-mobile.openapi.json`) fournit déjà `GET /contents` et `GET /search`, mais l'application ne les expose pas dans une vue correspondante.

## What Changes

- Ajouter la consommation de `GET /contents` avec les paramètres `type`, `sort`, `search`, `page`, `perPage`, `lang` pour lister le catalogue (liste paginée).
- Ajouter la consommation de `GET /search` (`q`, `type`, `page`, `perPage`, `lang`) pour la recherche globale tolérante aux fautes, avec `SearchHit` (id, title, type, categoryId, intervenantId, publishedAt) et `meta` (total, page, perPage, query).
- Concevoir et créer un écran « Contenus » mobile reproduisant la page `/contents` : filtres par type (Tous / Vidéos / Audio / Articles), tris (Récents / Plus vus / Titre), grille/liste de cartes de contenus, pagination (Précédent / Suivant), navigation vers l'écran de détail existant (`GET /contents/{idOrSlug}`), et point d'entrée vers la recherche.
- Concevoir et créer une vue de recherche (champ de saisie + résultats) branchée sur `GET /search`, avec navigation vers le détail du contenu trouvé.
- Ajouter les couches Flutter (entités, modèles, service distant, repository, usecases, blocs, pages) selon l'architecture existante du projet.

## Capabilities

### New Capabilities

- `contents-catalog`: Consultation du catalogue de contenus paginé et filtrable via `GET /contents` (type, tri, pagination) dans une page dédiée, avec ouverture du détail d'un contenu.
- `content-search`: Recherche globale de contenus via `GET /search` (requête texte, filtre de type, pagination) et affichage des résultats.

### Modified Capabilities

- None.

## Impact

- Contrat API : `api/lpdv-mobile.openapi.json` (endpoints `GET /contents`, `GET /contents/{idOrSlug}`, `GET /search` déjà déclarés, appels publics `security: []`).
- Client mobile Flutter : nouvelle fonctionnalité `contents` (catalogue + recherche), réutilisation des entités/modèles `Content`, `PageContent`, du service distant home ou nouveau service dédié, injection `getIt`/`injectable`, navigation depuis l'écran d'accueil ou la barre de navigation.
- Aucune modification serveur requise (endpoints déjà présents dans le contrat).
- Hors périmètre : catégories, tags, émissions, favoris, et refonte des sections existantes de l'accueil.
