# Tasks — contents-catalog-search

## 1. Modèles, entités et services distants

- [x] 1.1 Créer l'entité `SearchHit`/`SearchMeta`/`SearchResult` dans `lib/feature/contents/domaine/entities/search_result.dart` et vérifier par `flutter analyze lib/feature/contents` qu'il n'y a aucune erreur
- [x] 1.2 Créer les modèles freezed/json `SearchHitModel`/`SearchMetaModel`/`SearchResultModel` avec conversion `.toDomain` dans `lib/feature/contents/data/models/search_result_model.dart` et vérifier la génération via `flutter pub run build_runner build --delete-conflicting-outputs`
- [x] 1.3 Créer `ContentsRemoteService` et son implémentation (`GET contents` paramétré `type`, `sort`, `search`, `page`, `perPage`, `lang` et `GET search` avec `q`, `type`, `page`, `perPage`, `lang`) en réutilisant `getRequest` et `PageContentModel`, puis vérifier la compilation avec `flutter analyze`
- [x] 1.4 Créer `ContentsRepository` + `ContentsRepositoryImpl` et les usecases (`GetContentsUsecase`, `SearchContentsUsecase`) avec `@lazySingleton`, puis vérifier l'injection par `flutter pub run build_runner build --delete-conflicting-outputs` et `flutter analyze`

## 2. Catalogue de contenus

- [x] 2.1 Créer `ContentsCatalogBloc` (états `ApiState<PageContent>`, critères type/sort/page ; tout changement de filtre ou tri remet page=1) dans `lib/feature/contents/presentation/bloc/` et vérifier par des tests unitaires du bloc (chargement, changement de type, changement de tri, pagination) avec `flutter test`
- [x] 2.2 Créer `ContentsScreen` (filtres Tous/Vidéos/Audio/Articles, tris Récents/Plus vus/Titre, grille de cartes, pagination Précédent/Suivant bornée, états chargement/vide/erreur) et vérifier l'affichage avec `flutter analyze` et un test widget de rendu des états
- [x] 2.3 Brancher l'ouverture de `ContentDetailScreen` au tap d'une carte (passage du `Content` et de la liste courante) et vérifier la navigation manuelle/au test widget

## 3. Recherche globale

- [x] 3.1 Créer `ContentSearchBloc` (états `ApiState<SearchResult>`, requête vide sans appel API, filtre type, pagination, gestion 400/429) et vérifier par des tests unitaires avec `flutter test`
- [x] 3.2 Créer `ContentSearchScreen` (champ de saisie, filtre type, liste des `SearchHit`, pagination, états vide/erreur) et vérifier par un test widget
- [x] 3.3 Brancher l'ouverture du détail depuis un résultat : charger le contenu complet via `GetCategoriesContentsByIdSlugUsecase` (id du hit) puis naviguer vers `ContentDetailScreen`, avec fallback `Content` minimal, et vérifier par un test widget

## 4. Intégration et vérification finale

- [x] 4.1 Ajouter le point d'entrée vers `ContentsScreen` (et la recherche) depuis `HomeScreen` et vérifier la navigation dans l'application
- [x] 4.2 Exécuter `flutter analyze` et `flutter test` sur l'ensemble du projet et corriger toute régression introduite
- [x] 4.3 Vérifier les appels réels sur l'environnement de production (`GET /contents?type=video&sort=popular&page=1&perPage=12&lang=fr` et `GET /search?q=grace&page=1&lang=fr`) via les tests ou une vérification manuelle

## Workflow follow-up

- Archiver le changement après validation des exigences de revue du projet.
- Vérifier le résultat archivé.
