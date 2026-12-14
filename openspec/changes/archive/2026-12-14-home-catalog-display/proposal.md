## Why

L'écran d'accueil (`lib/feature/home/`) affiche aujourd'hui du contenu en dur (titres, images, événements statiques) sans appeler l'API. Le backend expose déjà le catalogue public via `GET /contents` et `GET /contents/{idOrSlug}` (OpenAPI `lpdv-mobile.openapi.json`, tag `Catalogue`). L'utilisateur ne peut donc pas parcourir les véritables contenus (vidéos, audios, articles) depuis l'accueil.

## What Changes

- Implémenter l'affichage du catalogue de contenus dans `lib/feature/home/`
- Ajouter les couches `data/` et `domaine/` à `lib/feature/home/` suivant l'architecture propre déjà établie dans `lib/feature/auth/` (repository → remote service → usecase → bloc → page)
- Consommer `GET /contents` (liste paginée, filtres type/category/intervenant/featured/kids/search) et `GET /contents/{idOrSlug}` (détail d'un contenu)
- Mapper le schéma `Content` de l'OpenAPI vers des entités de domaine, puis vers des modèles d'affichage

## Capabilities

### New Capabilities

- `home-catalog`: affichage du catalogue de contenus depuis l'écran d'accueil, avec liste paginée et détail d'un contenu

### Modified Capabilities

- None

## Impact

- `lib/feature/home/` (nouveaux dossiers `data/`, `domaine/`, refonte de `presentation/`)
- `lib/core/model/api/request_handler/request_handler.dart` (réutilisé pour le mapping `Either<Failure, R>`)
- `lib/core/storage/auth_token_storage.dart` (non requis : catalogue public, `security: []`)
- `api/lpdv-mobile.openapi.json` (contrat de référence, aucun changement)
- Aucun changement backend
