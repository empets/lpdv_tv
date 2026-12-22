# Tasks — library-catalog-search

## 1. Modèle de format et accès API

- [x] 1.1 Créer l'énumération `BookFormat` (`papier` « Physique », `ebook` « Ebook », `audio` « Audio ») avec `apiValue`, `label` et `fromApiValue` dans `lib/feature/library/domaine/entities/book_filters.dart`, puis vérifier par `flutter analyze lib/feature/library` qu'il n'y a aucune erreur
- [x] 1.2 Ajouter un test `test/feature/library/library_remote_service_test.dart` vérifiant que `LibraryRemoteServiceImpl.getBooks(format: 'ebook', lang: 'fr')` appelle `GET /books?format=ebook&lang=fr`, que `getBooks(lang: 'fr')` appelle `GET /books?lang=fr`, et que la réponse réelle (tableau avec `format`, `priceCents`, `currency`) est correctement parsée, puis vérifier avec `flutter test test/feature/library`

## 2. Bloc de navigation de la librairie et recherche

- [x] 2.1 Créer `LibraryBrowseEvent` (`FetchLibraryBooksEvent({format})`, `ChangeLibraryFormatEvent(format)`, `ChangeLibrarySearchEvent(query)`) et `LibraryBrowseBloc` (`@injectable`, état `ApiState<List<Book>>`, getters `currentFormat`/`currentQuery`, chargement via `GetBooksUsecase` avec `lang: 'fr'`) dans `lib/feature/library/presentation/bloc/`, puis vérifier la compilation par `flutter analyze`
- [x] 2.2 Implémenter le filtrage local insensible à la casse et aux accents (titre, description, auteur, catégorie) sans appel API lors d'un changement de requête, et vérifier par des tests unitaires (`test/feature/library/library_browse_bloc_test.dart`) couvrant chargement, changement de format, recherche casse/accents, combinaison format + recherche, effacement et échec, exécutés avec `flutter test`
- [x] 2.3 Régénérer l'injection (`flutter pub run build_runner build`) pour enregistrer `LibraryBrowseBloc` et vérifier que `flutter analyze` ne remonte aucune erreur

## 3. Écran Librairie

- [x] 3.1 Créer `LibraryScreen` (`lib/feature/library/presentation/page/library_screen.dart`) avec AppBar « Librairie », champ de recherche (avec bouton d'effacement), filtres Tous formats / Physique / Ebook / Audio et états chargement / vide / erreur avec Réessayer, puis vérifier avec `flutter analyze` et des tests widget de rendu des états
- [x] 3.2 Créer la carte d'ouvrage (couverture 3/4 avec fallback, badge de format, titre, auteur, prix formaté en XOF ou « Gratuit ») et la grille 2 colonnes, puis vérifier l'affichage par test widget sur des ouvrages avec et sans `coverUrl`
- [x] 3.3 Brancher l'ouverture de `BookDetailScreen(book: book)` au tap d'une carte et vérifier la navigation par test widget (écran de détail affiché)
- [x] 3.4 Vérifier par tests widget que la saisie filtre les ouvrages sans nouvel appel API, que le changement de format déclenche `ChangeLibraryFormatEvent`, et que la combinaison format + recherche puis l'effacement affichent les bons résultats (`flutter test test/feature/library`)

## 4. Intégration et vérification finale

- [x] 4.1 Brancher l'action « Tout voir » de la section « Nos livres » de `HomeScreen` vers `LibraryScreen` et vérifier la navigation par un test widget ou une vérification manuelle
- [x] 4.2 Exécuter `flutter analyze` et `flutter test` sur l'ensemble du projet et corriger toute régression introduite
- [x] 4.3 Vérifier les appels réels attendus (`GET /books?lang=fr`, `GET /books?format=ebook&lang=fr`, `GET /books?format=papier&lang=fr`, `GET /books?format=audio&lang=fr` et détail `GET /books/{idOrSlug}`) via les tests de service et de bloc

## Workflow follow-up

- Archiver le changement après validation des exigences de revue du projet.
- Vérifier le résultat archivé.
