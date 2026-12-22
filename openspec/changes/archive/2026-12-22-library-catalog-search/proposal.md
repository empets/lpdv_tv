# Proposal — library-catalog-search

## Why

La page publique https://laparoledevie.tv/library expose le catalogue de la librairie (ouvrages physiques, ebooks, livres audio) avec un filtre par format et un accès au détail de chaque ouvrage. L'application Flutter dispose déjà de la couche API de la librairie (`GET /books`, `GET /books/{idOrSlug}`, `GET /authors`, `GET /books/{id}/download`, `GET /shelf`) et d'un écran de détail `BookDetailScreen`, mais aucune vue dédiée ne permet de parcourir tout le catalogue ni de rechercher un ouvrage — l'accueil n'affiche qu'une rangée « Nos livres » sans navigation.

## What Changes

- Ajouter un écran « Librairie » (`LibraryScreen`) reproduisant la page `/library` : en-tête, filtres de format (Tous formats, Physique, Ebook, Audio), grille de cartes d'ouvrages (couverture, badge format, titre, prix en XOF), états chargement / vide / erreur, et ouverture de `BookDetailScreen` au tap.
- Consommer `GET /books` avec le paramètre `format` (`papier`, `ebook`, `audio`) pour le filtre de format et `lang=fr` par défaut ; réutiliser le service/repository existants de la librairie.
- Ajouter une recherche dans la librairie : champ de saisie filtrant les ouvrages retournés par `GET /books` sur le titre, la description, l'auteur et la catégorie (insensible à la casse et aux accents), combinable avec le filtre de format. La recherche est locale au client car le contrat OpenAPI n'expose aucun paramètre `search`/`q` sur `GET /books` (vérifié : le serveur ignore ces paramètres) et `GET /search` n'indexe pas les livres (réponse vide pour des titres d'ouvrages, `SearchHit.type` limité à `video`/`audio`/`article`).
- Brancher le point d'entrée existant « Tout voir » de la section « Nos livres » de `HomeScreen` vers `LibraryScreen`.
- Ajouter deux nouvelles capacités spec : `library-catalog` et `library-search`.

## Capabilities

### New Capabilities

- `library-catalog`: Consultation du catalogue de la librairie via `GET /books`, filtrage par format, affichage de la grille d'ouvrages, gestion des états et ouverture du détail d'un ouvrage.
- `library-search`: Recherche d'ouvrages dans la librairie (filtrage local des résultats de `GET /books` sur titre/description/auteur/catégorie), combinée au filtre de format.

### Modified Capabilities

- None.

## Impact

- Contrat API : `api/lpdv-mobile.openapi.json` (`GET /books`, `GET /books/{idOrSlug}` déjà déclarés, publics `security: []`). Aucune modification serveur requise.
- Client mobile Flutter : feature `library` (nouveau `LibraryBrowseBloc`, `LibraryScreen`, widgets de carte, énumération de format), réutilisation de `Book`, `BookModel`, `LibraryRemoteService`, `LibraryRepository`, `GetBooksUsecase`, `BookDetailScreen`. Mise à jour du point d'entrée « Nos livres » de `HomeScreen`.
- Hors périmètre : achat/paiement, téléchargement signé (déjà dans le détail), écran des auteurs, étagère personnelle (`GET /shelf`), pagination (l'API `GET /books` retourne un tableau sans métadonnées de pagination).
