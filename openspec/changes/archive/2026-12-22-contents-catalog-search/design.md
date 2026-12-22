# Design — contents-catalog-search

## Context

Voir `proposal.md` — Why. L'application Flutter suit une clean architecture par feature (`data/models`, `data/remote_service`, `data/repository`, `domaine/entities`, `domaine/repository`, `domaine/usecase`, `presentation/bloc`, `presentation/page`), avec injection `getit`/`injectable`, gestion d'état `ApiState` (`initial`, `load`, `success`, `failed`) et appels HTTP via `getRequest` + intercepteur d'authentification (headers posés automatiquement).

Le catalogue existant est partagé par la feature `home` : entités `Content`/`PageContent`/`PageMeta`, modèles `ContentModel`/`PageContentModel`, `HomeRemoteService`/`HomeRepository` (`GET contents`, `GET contents/{idOrSlug}`), usecase `GetCategoriesContentsByIdSlugUsecase`, et l'écran de détail `ContentDetailScreen(content, contentsList)`. Les endpoints `/contents` et `/search` sont publics (`security: []`).

## Goals / Non-Goals

**Goals :**
- Réutiliser les entités/modèles `Content`/`PageContent` existants et étendre le service/repository ou créer un service dédié pour `GET /contents` paramétré et `GET /search`.
- Livrer une page « Contenus » (filtres type, tri, pagination, grille de cartes, état vide/erreur) et une vue de recherche (champ, filtre type, pagination, résultats).
- Rendre les deux vues accessibles depuis la navigation existante et ouvrir `ContentDetailScreen` au tap.

**Non-Goals :**
- Refonte des sections de l'accueil ni de `ContentDetailScreen`.
- Ajout de dépendances (pas de debounce/cache tiers) : la recherche se déclenche sur validation/entrée.
- Endpoints catégories/tags/émissions/favoris.

## Decisions

### 1. Feature dédiée `contents`
Créer `lib/feature/contents/` plutôt que d'étendre `home` : c'est une capacité autonome (catalogue + recherche) avec sa propre page. Les entités et modèles `Content`, `PageContent`, `PageMeta`, `ContentModel`, `PageContentModel` de `feature/home` sont réutilisés (imports) pour éviter la duplication.

Alternative écartée : tout ajouter dans `HomeRemoteService`/`HomeBloc` — mélangerait les responsabilités et gonflerait un service déjà chargé.

### 2. Service distant paramétré
`ContentsRemoteService` (impl `@LazySingleton(as: ContentsRemoteService)`) avec :
- `getContents({ContentType? type, ContentSort? sort, String? search, int page, int perPage, String lang})` → `GET contents?...` via `getRequest<PageContentModel>`.
- `search({required String query, String? type, int page, int perPage, String lang})` → `GET search?...` via `getRequest<SearchResultModel>`.

Les paramètres sont construits avec `Uri`/query map (encodage de `q`) ; seuls les paramètres non nuls/par défaut sont ajoutés. `perPage` par défaut raisonnable (ex. 12) et `lang=fr`.

### 3. Modèle de recherche `SearchHit`
Ajouter `SearchHitModel` + entité `SearchHit` (`id`, `title`, `type`, `categoryId?`, `intervenantId?`, `publishedAt?`) et `SearchMeta` (`total`, `page`, `perPage`, `query`) + `SearchResult { data, meta }` dans la feature `contents`. Le `type` est une string (`video`/`audio`/`article`), alignée sur `Content.type`.

### 4. Blocs
- `ContentsCatalogBloc` : état `ApiState<PageContent>` + état des critères courants (type, sort, page) porté par l'événement ; événements `FetchContents({type, sort, page})`, `ChangeType`, `ChangeSort`, `ChangePage`. Chaque événement émet `load` puis `success`/`failed` ; tout changement de filtre/tri remet `page=1`.
- `ContentSearchBloc` : état `ApiState<SearchResult>` ; événements `SearchContents({query, type, page})`, `SearchTypeChanged`, `SearchPageChanged`. Requête vide → ne pas appeler l'API et rester dans un état vide.

Réutilisation de `ApiState` existant (`core/model/api/api_state.dart`).

### 5. Pages et navigation
- `ContentsScreen` : Scaffold avec AppBar (titre « Contenus », action loupe ouvrant `ContentSearchScreen`), filtres type en `TabBar`/chips, sélecteur de tri (`DropdownButton` ou menu), grille de cartes façon site (vignette, titre, intervenant, durée pour vidéo/audio), pagination Précédent/Suivant avec `meta.page`/`meta.lastPage`, états chargement (shimmer), vide et erreur.
- `ContentSearchScreen` : `TextField` de recherche, filtre type, liste de résultats (`SearchHit`) et pagination. Tap sur un contenu/résultat : utiliser `GetCategoriesContentsByIdSlugUsecase` (ou l'entité déjà disponible pour le catalogue) pour obtenir le `Content` complet puis `Navigator.push` vers `ContentDetailScreen(content, contentsList)`.
- Point d'entrée : ajouter une action/raccourci depuis `HomeScreen` (ex. icône recherche/« Voir tout » vers `ContentsScreen`) ; pas de changement obligatoire de la bottom bar.

### 6. Injection
Ajouter les annotations `@lazySingleton`/`@injectable` puis régénérer `injection_container.config.dart` via `flutter pub run build_runner build --delete-conflicting-outputs` (le projet génère freezed/json_serializable/injectable).

## Risks / Trade-offs

- [Régénération de code (`build_runner`) nécessaire] → exécuter `build_runner` après ajout des modèles/injections ; vérifier `flutter analyze`.
- [`ContentDetailScreen` exige un `Content` complet et une `contentsList`] → pour un `SearchHit` (champs réduits), charger le détail via `GET /contents/{id}` avant navigation ; fallback : construire un `Content` minimal depuis le hit.
- [Fuite de requêtes de recherche] → déclencher sur validation/entrée et annuler/ignorer les réponses obsolètes dans le bloc ; prévoir message 429.
- [Paramètre `search` de `GET /contents` vs `GET /search`] → le catalogue utilise `search` (filtre simple), la vue recherche utilise `GET /search` (Meilisearch tolérant aux fautes) ; ne pas confondre les deux.

## Migration Plan

Aucune migration de données. Ajout additif de fichiers ; déploiement via build Flutter standard. Rollback = retirer la feature et le point d'entrée.

## Open Questions

- Le détail doit-il être chargé par `id` (SearchHit) ou par `slug` ? Le contrat accepte `idOrSlug` ; utiliser l'`id` du hit (ou du contenu catalogue).
- Emplacement exact du point d'entrée « Contenus » (icône sur l'accueil vs onglet) à confirmer à l'implémentation, sans impact sur les specs.
