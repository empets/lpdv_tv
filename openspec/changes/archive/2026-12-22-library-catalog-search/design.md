# Design — library-catalog-search

## Context

Voir `proposal.md` — Why. La feature `lib/feature/library` existe déjà avec :

- entités `Book`, `LibraryAuthor`, `SignedDownload` et modèles freezed/json associés (le JSON réel de `GET /books` contient aussi `isPublished`, `isbn`, `createdAt`, `updatedAt`, ignorés et non nécessaires à cette vue) ;
- `LibraryRemoteService`/`LibraryRepositoryImpl` et usecases `GetBooksUsecase` (`GET /books` avec `format`, `free`, `author`, `lang`), `GetBookUsecase`, `GetAuthorsUsecase`, `GetBookDownloadUsecase`, `GetShelfUsecase` ;
- `LibraryCatalogBloc` (utilisé par l'accueil, événements `FetchBooksEvent`/`FetchShelfEvent`, état `ApiState<List<Book>>`) et `BookDetailScreen` (déjà branché sur `GET /books/{idOrSlug}` et `GET /books/{id}/download`).

La page publique `/library` affiche un en-tête, les filtres « Tous formats / Physique / Ebook / Audio », une grille d'ouvrages et un lien vers le détail. Le contrat OpenAPI et le serveur réel confirment que `GET /books` accepte `format` (`papier`, `ebook`, `audio`), `free`, `author`, `lang`, retourne un tableau non paginé, et n'expose aucun paramètre de recherche (`search`/`q` sont ignorés). `GET /search` (Meilisearch) ne référence pas les livres (`SearchHit.type` limité à `video`/`audio`/`article`, réponse vide sur des titres d'ouvrages). L'accueil possède déjà une section « Nos livres » avec un `onTap` « Tout voir » commenté vers un futur écran.

## Goals / Non-Goals

**Goals :**
- Livrer une page Librairie (`LibraryScreen`) avec filtre de format via `GET /books`, recherche locale des ouvrages, grille de cartes et navigation vers `BookDetailScreen`.
- Réutiliser les couches data/domaine existantes sans ajouter de dépendance.
- Brancher l'entrée « Tout voir » de la section « Nos livres » de `HomeScreen`.

**Non-Goals :**
- Pagination (absente de `GET /books`) ou recherche serveur (inexistante pour les livres).
- Écran auteurs, étagère personnelle, achat/paiement, refonte de `BookDetailScreen`.
- Ajout des champs `isbn`/`isPublished`/timestamps au modèle `Book`.

## Decisions

### 1. Nouveau `LibraryBrowseBloc` dédié à la page
Ne pas modifier le type d'état de `LibraryCatalogBloc` (utilisé par `HomeScreen` avec `ApiState<List<Book>>`). Créer `LibraryBrowseBloc` (`@injectable`, événements `FetchLibraryBooksEvent({format})`, `ChangeLibraryFormatEvent(format)`, `ChangeLibrarySearchEvent(query)`) avec état `ApiState<List<Book>>`, champs privés `_format`, `_query`, `_allBooks`, `_loaded`.

- `Fetch`/`ChangeFormat` : émet `load`, appelle `GetBooksUsecase(GetBooksParams(format: _format, lang: 'fr'))`, stocke `_allBooks` et émet `success(_applySearch(_allBooks))` ; en cas d'échec émet `failed(message)`.
- `ChangeSearch` : met à jour `_query` sans appel API ; si `_loaded`, émet `success(_applySearch(_allBooks))` (ce qui passe aussi à une liste vide → état « aucun ouvrage trouvé »). Si le catalogue n'est pas encore chargé, aucune émission.
- Getters `currentFormat`, `currentQuery` exposés pour l'UI.

Alternative écartée : réutiliser `LibraryCatalogBloc` et filtrer dans le widget — la recherche et le format seraient éparpillés dans l'UI et difficiles à tester unitairement.

### 2. Filtrage local insensible à la casse et aux accents
`_applySearch` normalise la requête et les champs candidats (titre, description, nom de l'auteur, catégorie) en minuscules puis sans diacritiques (table de remplacement des lettres accentuées françaises courantes, sans dépendance externe). Si la requête normalisée est vide, tous les ouvrages sont retournés. L'ordre renvoyé par l'API est conservé.

### 3. Enumération de format
Ajouter `BookFormat` (`papier` libellé « Physique », `ebook` libellé « Ebook », `audio` libellé « Audio ») dans `lib/feature/library/domaine/entities/book_filters.dart` avec `apiValue`, `label` et `fromApiValue`, sur le modèle de `ContentType` de la feature `contents`. Le filtre « Tous formats » correspond à `format == null` et n'envoie pas de paramètre `format`.

### 4. `LibraryScreen` et carte d'ouvrage
- `LibraryScreen` fournit `LibraryBrowseBloc` via `getIt`, déclenche `FetchLibraryBooksEvent()` à l'ouverture.
- AppBar « Librairie » avec retour ; champ de recherche (`TextField` avec bouton d'effacement quand la requête n'est pas vide) ; rangée horizontale de filtres de format ; contenu `BlocBuilder` :
  - `initial`/`load` → `CircularProgressIndicator` ;
  - `failed` → message + bouton « Réessayer » (relance `FetchLibraryBooksEvent` avec le format courant) ;
  - `success` vide → « Aucun ouvrage trouvé. » si requête non vide, sinon « Aucun ouvrage disponible. » ;
  - `success` non vide → `GridView` 2 colonnes, cartes avec couverture 3/4 (`Image.network` + fallback), badge de format, titre (2 lignes max), auteur si présent, prix formaté (`priceCents / 100`, sans décimales inutiles, suffixé par la devise, ou « Gratuit »).
- Tap sur une carte → `Navigator.push` vers `BookDetailScreen(book: book)` (déjà existant).
- `ContentsEntryBar` n'est pas modifié ; l'entrée se fait par la section « Nos livres » de l'accueil : remplacer le `onTap` commenté de `_Section(title: 'Nos livres', ...)` par la navigation vers `LibraryScreen`.

### 5. Vérification des appels API
Ajouter un test du service (`MockClient`) vérifiant `GET /books?format=ebook&lang=fr`, `GET /books?lang=fr`, et le parsing de la réponse réelle (tableau d'ouvrages avec `format`, `priceCents`, `currency`). Le détail `GET /books/{idOrSlug}` reste couvert par `BookDetailScreen` existant et ses tests/blocs.

## Risks / Trade-offs

- [La recherche locale porte sur les ouvrages du format courant seulement] → comportement attendu (spec `library-search`) ; le changement de format recharge la liste puis réapplique la requête.
- [Passage à l'échelle si le catalogue devient paginé] → `_applySearch` et le bloc sont isolés ; une future API de recherche/pagination pourra remplacer le filtrage local sans changer l'UI.
- [`GET /books` peut renvoyer beaucoup d'ouvrages sans pagination] → volume actuel faible (une douzaine) ; pas de mesure supplémentaire.
- [Format inconnu renvoyé par l'API] → utiliser `BookFormat.fromApiValue` avec fallback affichant la valeur brute du champ `format`.

## Migration Plan

Aucune migration de données. Ajout additif de fichiers et activation de la navigation « Tout voir ». Rollback = retirer `LibraryScreen`/`LibraryBrowseBloc` et restaurer le `onTap` commenté.

## Open Questions

- Aucune question bloquante : la recherche locale est retenue car l'API n'offre pas de recherche livres.
