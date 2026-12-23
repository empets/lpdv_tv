# Tasks — bible-reader-reading-plans

## 1. Socle technique, modèles et accès API

- [x] 1.1 Ajouter `putRequest<T>` dans `lib/core/model/api/request_handler/api_request.dart` (calqué sur `postRequest`, avec `ignoreResponseBody`) et compléter `test/core/model/api/request_handler/api_request_test.dart` pour couvrir succès, corps JSON envoyé, réponse vide et erreurs 400/404/500 ; vérifier avec `flutter test test/core/model/api/request_handler`
- [x] 1.2 Créer les entités freezed de `lib/feature/bible/domaine/entities/` (`BibleTranslation`, `BibleBook`, `BibleChapter`, `BibleVerse`, `VerseRef`, `BibleMarks`, `ReadingPlanSummary`, `ReadingPlanDetail`, `ReadingPlanDay`, `ReadingPlanRef`, `ReadingPlanProgress`) et les modèles JSON associés dans `data/models/` avec `fromJson`/`toDomain` (champs inconnus ignorés, parsing versets acceptant un tableau ou une enveloppe `{data: [...]}`), puis générer avec `flutter pub run build_runner build` et vérifier avec `flutter analyze lib/feature/bible`
- [x] 1.3 Créer `BibleRemoteService`/`BibleRemoteServiceImpl` pour `/bible/translations`, `/bible/books`, `/bible/{book}/chapters`, `/bible/{book}/{chapter}`, `/bible/search`, `/bible/verse-of-the-day`, `/bible/marks` (GET/PUT), `/reading-plans`, `/reading-plans/{slug}`, `/reading-plans/{slug}/start`, `/reading-plans/{slug}/progress` (query strings vides omises, `lang=fr` par défaut, corps `{book, chapter, verse, bookmarked}` et `{day}`), et vérifier par `test/feature/bible/bible_remote_service_test.dart` (MockClient : URL, querystring, corps, parsing de chaque réponse) exécuté avec `flutter test test/feature/bible`
- [x] 1.4 Créer `BibleRepository`/`BibleRepositoryImpl` (`handlerRequestMapToDomain`) et les usecases `@lazySingleton` correspondants dans `domaine/usecase/`, avec `test/feature/bible/bible_repository_test.dart` couvrant le mapping succès et échec de chaque opération ; vérifier avec `flutter test test/feature/bible`
- [x] 1.5 Régénérer l'injection (`flutter pub run build_runner build`) pour enregistrer remote service, repository et usecases, puis vérifier que `flutter analyze` ne remonte aucune erreur

## 2. Lecteur biblique et verset du jour

- [x] 2.1 Créer `BibleReaderBloc` (état `BibleReaderState`, événements `LoadBibleEvent`, `SelectTranslationEvent`, `SelectBookEvent`, `SelectChapterEvent`, `GoToPreviousChapterEvent`, `GoToNextChapterEvent`, `RetryBibleReaderEvent`) gérant traductions (défaut `isDefault` sinon première), livres, chapitres, versets, navigation entre chapitres et ouverture directe sur `initialBook`/`initialChapter`, puis vérifier par `test/feature/bible/bible_reader_bloc_test.dart` (`flutter test`)
- [x] 2.2 Créer `BibleReaderScreen` (liste des livres groupés AT/NT, grille des chapitres, liste des versets avec référence, boutons précédent/suivant, sélecteur de traduction, `PopScope`, états chargement/vide/erreur + Réessayer) en respectant `MyPalette`/`MyColors`/`GoogleFonts.roboto`/screenutil, et vérifier par des tests widget dans `test/feature/bible/bible_reader_screen_test.dart` (parcours livres → chapitres → versets, erreur, navigation)
- [x] 2.3 Créer `VerseOfTheDayBloc` (`FetchVerseOfTheDayEvent`, état `ApiState<BibleVerse?>`) et ses tests unitaires couvrant succès, réponse invalide et échec ; vérifier avec `flutter test test/feature/bible`
- [x] 2.4 Créer le widget `VerseOfTheDaySection` (référence, texte, action « Lire la Bible » ouvrant `BibleReaderScreen`, masqué si vide/échec) et l'intégrer à `HomeScreen` (`BlocProvider` dans le `MultiBlocProvider`, fetch initial + pull-to-refresh, cas `bible` et `reading-plans` dans `_navigateToHeroCta`) ; vérifier par des tests widget (section affichée, masquée en échec, navigation vers le lecteur et vers les plans) exécutés avec `flutter test`
- [x] 2.5 Brancher le sélecteur de traduction et les actions AppBar du lecteur (recherche vers `BibleSearchScreen` à créer en 3.2, plans de lecture vers `ReadingPlansScreen` à créer en 5.2, marque-pages vers `BibleBookmarksScreen` à créer en 4.2) puis vérifier la compilation avec `flutter analyze`

## 3. Recherche biblique

- [x] 3.1 Créer `BibleSearchBloc` (état `BibleSearchState` avec `query`, `results`, `total`, `page`, `isLoadingMore` ; événements `SubmitBibleSearchEvent`, `LoadMoreBibleSearchEvent`, `RetryBibleSearchEvent`) : requête vide sans appel API, page 1, pagination tant que `results.length < total`, conservation des résultats en cas d'échec de « Charger plus », puis vérifier par `test/feature/bible/bible_search_bloc_test.dart`
- [x] 3.2 Créer `BibleSearchScreen(translationCode)` (champ de recherche, liste référence + texte, bouton « Charger plus », états initial/chargement/vide/erreur et ouverture du lecteur sur le livre/chapitre d'un résultat) et vérifier par des tests widget dans `test/feature/bible/bible_search_screen_test.dart` exécutés avec `flutter test`

## 4. Marque-pages bibliques

- [x] 4.1 Créer `BibleBookmarksBloc` (état `BibleBookmarksState` avec `marks` et `pendingKeys` ; événements `LoadBibleMarksEvent`, `ToggleBibleMarkEvent`) : chargement `GET /bible/marks`, bascule `bookmarked: true/false` via PUT, échec laissant l'état inchangé, puis vérifier par `test/feature/bible/bible_bookmarks_bloc_test.dart`
- [x] 4.2 Ajouter l'icône marque-page par verset dans `BibleReaderScreen` (branchée sur `BibleBookmarksBloc` chargé à l'ouverture, désactivée pendant `pendingKeys`) et créer `BibleBookmarksScreen` (liste des références, état vide, erreur + Réessayer, tap ouvrant le lecteur sur le chapitre) ; vérifier par des tests widget dans `test/feature/bible/bible_bookmarks_screen_test.dart` exécutés avec `flutter test`

## 5. Plans de lecture

- [x] 5.1 Créer `ReadingPlansBloc` (`FetchReadingPlansEvent`, `RefreshReadingPlansEvent`) et `ReadingPlanDetailBloc` (état `ReadingPlanDetailState` avec `detail`, `isStarting`, `pendingDays` ; événements `FetchReadingPlanEvent`, `StartReadingPlanEvent`, `MarkReadingPlanDayEvent`) : liste, détail, démarrage, validation d'un jour avec remplacement de `userProgress` par la progression retournée, jour déjà complété non revalidé, échec conservant la progression ; vérifier par `test/feature/bible/reading_plans_bloc_test.dart`
- [x] 5.2 Créer `ReadingPlansScreen` (titre, description, durée, progression `completedCount/durationDays` et `currentDay`, accès au détail puis `RefreshReadingPlansEvent` au retour) et `ReadingPlanDetailScreen` (en-tête, bouton « Commencer », jours avec titre/références/notes, validation par jour, états de chargement et erreur + Réessayer), branchés depuis l'action « Plans de lecture » du lecteur biblique ; vérifier par des tests widget dans `test/feature/bible/reading_plans_screen_test.dart` exécutés avec `flutter test`

## 6. Intégration et vérification finale

- [x] 6.1 Régénérer l'injection finale (`flutter pub run build_runner build` — l'option `--delete-conflicting-outputs` a été retirée de cette version et ignorée) et vérifier que tous les blocs et usecases sont résolus sans erreur par `flutter analyze`
- [x] 6.2 Exécuter `flutter analyze` et `flutter test` sur l'ensemble du projet et corriger toute régression introduite (0 erreur analyze ; 83 fichiers de test hors 2 tests préexistants défaillants passent : 430 tests OK ; les tests `notification_screen_test` et `connectivity_controller_test` échouent/bloquent déjà sans lien avec ce changement)
- [x] 6.3 Valider les contrats réels incertains identifiés dans `design.md` via l'API réelle : `GET /bible/{book}/{chapter}` renvoie `{data: [...], meta: {...}}` avec `book` localisé et `bookCode` (parsing enveloppe + `bookCode` ajouté et testé) ; les chapitres/versets attendent le `book` localisé du catalogue (confirmé avec `Genèse`) ; le champ `day` de `POST /reading-plans/{slug}/progress` reste couvert par le test de service (`{day: dayNumber}`, endpoint authentifié non testable sans jeton) ; `flutter test test/feature/bible` passe

## Workflow follow-up

- Archiver le changement après validation des exigences de revue du projet.
- Vérifier le résultat archivé.
