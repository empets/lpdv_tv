# Design — bible-reader-reading-plans

## Context

Voir `proposal.md` — Why. Le projet est une app Flutter Clean Architecture par feature (`lib/feature/<feature>/{domaine,data,presentation}`) avec :

- dépendances `freezed`/`json_serializable` pour les entités et modèles, `injectable` pour la DI (`injection_container.config.dart`), `flutter_bloc` pour l'état (`ApiState<T>` : `InitialState`, `LoadState`, `SuccessState`, `FailedState`), `dartz` (`Either<Failure, T>`), `dio`/`http` via les helpers de `lib/core/model/api/request_handler/` (`getRequest`, `postRequest`, `patchRequest`, `deleteRequest`, `handlerRequestMapToDomain`) ;
- patrons de référence récents : `lib/feature/library/` (remote service avec `_endpoint` filtrant les query params vides, repository `handlerRequestMapToDomain`, blocs `@injectable`, écrans avec `MyPalette.of(context)` + `GoogleFonts.roboto` + `flutter_screenutil`) et `lib/feature/live/` ;
- navigation par `Navigator.push(MaterialPageRoute)` (pas de `go_router` utilisé), onglets `IndexedStack` dans `OverviewScreen` ;
- `HomeScreen` (`lib/feature/home/presentation/page/home_screen.dart`) compose ses blocs dans un `MultiBlocProvider`, expose `RefreshTriggerListener` et route déjà les CTA de slides via `_navigateToHeroCta` (cas `live`, `contents`, `library`, `video`, `shows`) ;
- l'intercepteur auth ajoute automatiquement `Content-Type`, `Accept` et `Authorization: Bearer` : aucune header à déclarer dans les remote services ;
- `api/lpdv-mobile.openapi.json` documente tous les endpoints `/bible/*` et `/reading-plans/*` ; `lib/core/model/api/request_handler/api_request.dart` ne possède pas de helper PUT.

## Goals / Non-Goals

**Goals :**
- Livrer la feature `lib/feature/bible/` complète (lecture, recherche, verset du jour, marque-pages, plans de lecture) en réutilisant les patrons `library`/`live`.
- Rendre la Bible accessible depuis l'accueil (verset du jour + CTA de slides) sans nouvelle dépendance.
- Isoler chaque contrat HTTP dans un modèle/remote service testable par `MockClient`.

**Non-Goals :**
- Audio de chapitre (`/bible/{book}/{chapter}/audio`), vidéos YouTube par livre, références croisées, dictionnaire, Strong, cartes, surlignages et notes (`highlights`/`notes` de `BibleMarks` ignorés), cache hors-ligne, achat de plans.
- Refonte de `ViewMoreScreen` (écran non branché dans la navigation actuelle) ou de la barre d'onglets.
- Pagination serveur de `/reading-plans` ou `/bible/books` (absente de l'API).

## Decisions

### 1. Découpage de la feature et DI
Créer `lib/feature/bible/` avec :

- `domaine/entities/` : `BibleTranslation`, `BibleBook`, `BibleChapter`, `BibleVerse`, `VerseRef`, `BibleMarks`, `ReadingPlanSummary`, `ReadingPlanDetail`, `ReadingPlanDay`, `ReadingPlanRef`, `ReadingPlanProgress` (freezed, comme `library/domaine/entities/book.dart`).
- `domaine/repository/bible_repository.dart` + `domaine/usecase/` : un usecase `@lazySingleton` par opération (`GetBibleTranslationsUsecase`, `GetBibleBooksUsecase`, `GetBibleChaptersUsecase`, `GetBibleVersesUsecase`, `SearchBibleVersesUsecase`, `GetVerseOfTheDayUsecase`, `GetBibleMarksUsecase`, `SetBibleMarkUsecase`, `GetReadingPlansUsecase`, `GetReadingPlanUsecase`, `StartReadingPlanUsecase`, `MarkReadingPlanDayUsecase`) sur le modèle de `GetBooksUsecase` (classe `Params` par usecase).
- `data/models/` : modèles freezed + `fromJson`/`toDomain` par entité, champs inconnus ignorés (pas de `@JsonSerializable` strict) pour tolérer les enrichissements du backend.
- `data/remote_service/bible_remote_service.dart` + `bible_remote_service_impl.dart` (`@LazySingleton(as: BibleRemoteService)`), `data/repository/bible_repository_impl.dart` (`@LazySingleton(as: BibleRepository)`).
- `presentation/bloc/`, `presentation/page/`, `presentation/widget/`.

Régénérer `injection_container.config.dart` par `flutter pub run build_runner build` (comme pour `library`). Alternative écartée : réutiliser les features `home`/`contents` — la Bible a ses propres contrats et un cycle de vie distinct.

### 2. Helper PUT dans le core
Ajouter `putRequest<T>({client, baseUrl, endpoint, body, fromJson, headers, timeout, ignoreResponseBody})` dans `api_request.dart`, calqué sur `postRequest` (même timeout, même `_handleResponse`, mêmes exceptions). `SetBibleMarkUsecase`/`BibleRemoteServiceImpl.setMark` l'utilise avec `ignoreResponseBody: true` et `fromJson: (_) => unit` (réponse 200 vide). Alternative écartée : `http.Client.put` direct dans le remote service — duplique la gestion d'erreurs et de timeout.

### 3. Contrats API et querystrings
Tous les endpoints publics sont appelés sans header explicite. Construire les query strings avec un helper `_endpoint(path, query)` qui omet les valeurs vides (patron `LibraryRemoteServiceImpl`). Paramètres `lang=fr` par défaut pour `books`, `verse-of-the-day`, `search`.

- `GET /bible/translations` → tableau `BibleTranslation`.
- `GET /bible/books?translation=&lang=fr` → tableau `BibleBook`.
- `GET /bible/{book}/chapters?translation=` → tableau `BibleChapter`.
- `GET /bible/{book}/{chapter}?translation=` → versets. **Le schéma OpenAPI de cette route décrit par erreur la forme de `/bible/{book}/videos`** ; supposer un tableau `BibleVerse` (ou une enveloppe `{data: [...]}`) et parser les deux formes dans le modèle (`_bibleVersesFromJson`). À confirmer contre l'API réelle pendant l'apply.
- `GET /bible/search?q=&translation=&page=&lang=fr` → `{data: [BibleVerse], meta: {total, query, translation}}`.
- `GET /bible/verse-of-the-day?lang=fr` (et `translation` si fourni) → `BibleVerse`.
- `GET /bible/marks` → `{bookmarks: [VerseRef], highlights: [...], notes: [...]}`, seuls `bookmarks` sont mappés.
- `PUT /bible/marks` → corps `{book, chapter, verse, bookmarked}` (plus `color`/`note` à `null` non envoyés), réponse vide.
- `GET /reading-plans` → tableau `ReadingPlanSummary` ; `GET /reading-plans/{slug}` → `ReadingPlanDetail` ; `POST /reading-plans/{slug}/start` → `ReadingPlanProgress` ; `POST /reading-plans/{slug}/progress` corps `{day: <dayNumber>}` → `ReadingPlanProgress`.

### 4. Blocs et états

- `BibleReaderBloc` (`@injectable`) : un seul bloc pilote le parcours traductions → livres → chapitres → versets. État freezed `BibleReaderState` avec `ApiState<List<BibleTranslation>> translations`, `ApiState<List<BibleBook>> books`, `ApiState<List<BibleChapter>> chapters`, `ApiState<List<BibleVerse>> verses`, `BibleTranslation? selectedTranslation`, `BibleBook? selectedBook`, `BibleChapter? selectedChapter`. Événements : `LoadBibleEvent({initialBook, initialChapter, translation})`, `SelectTranslationEvent(code)`, `SelectBookEvent(book)`, `SelectChapterEvent(chapter)`, `GoToPreviousChapterEvent`, `GoToNextChapterEvent`, `RetryBibleReaderEvent`. Le chargement initial enchaîne translations (choix `isDefault` sinon premier, ou traduction demandée) puis books ; si `initialBook`/`initialChapter` sont fournis (recherche, marque-page, CTA), charge chapters puis verses directement. Changer de traduction recharge les livres et, si un chapitre est ouvert, relance verses avec le nouveau code.
  Alternative écartée : un bloc par niveau d'écran — multiplierait les providers et compliquerait l'ouverture directe sur un chapitre.
- `BibleBookmarksBloc` (`@injectable`) : état freezed `BibleBookmarksState` avec `ApiState<List<VerseRef>> marks` et `Set<String> pendingKeys` (clé `book:chapter:verse`). Événements `LoadBibleMarksEvent`, `ToggleBibleMarkEvent(book, chapter, verse)`. Charge `GET /bible/marks` à l'ouverture ; `Toggle` envoie `bookmarked = !isMarked`, puis met à jour ou retire le `VerseRef` de la liste en cas de succès ; en cas d'échec, émet le message d'erreur (`AppAlert.showError`) sans modifier la liste. Partagé entre le lecteur (icône par verset) et la page « Marque-pages ».
- `BibleSearchBloc` (`@injectable`) : état freezed `BibleSearchState` avec `String query`, `ApiState<List<BibleVerse>> results`, `int total`, `int page`, `bool isLoadingMore`. Événements `SubmitBibleSearchEvent(query)` (réinitialise `page = 1`, n'appelle pas l'API si requête vide et vide les résultats), `LoadMoreBibleSearchEvent` (si `results.length < total`, `page + 1`, concatène les nouveaux versets), `RetryBibleSearchEvent`. La traduction active est passée au constructeur/à l'événement de recherche depuis l'écran.
- `VerseOfTheDayBloc` (`@injectable`) : état `ApiState<BibleVerse?>`, événement `FetchVerseOfTheDayEvent`. Sur échec, `FailedState` — la section accueil est masquée (pas d'alerte bloquante).
- `ReadingPlansBloc` (`@injectable`) : état `ApiState<List<ReadingPlanSummary>>`, événements `FetchReadingPlansEvent`, `RefreshReadingPlansEvent` (relance au retour du détail pour rafraîchir la progression).
- `ReadingPlanDetailBloc` (`@injectable`) : état freezed `ReadingPlanDetailState` avec `ApiState<ReadingPlanDetail> detail`, `bool isStarting`, `Set<int> pendingDays`. Événements `FetchReadingPlanEvent(slug)`, `StartReadingPlanEvent(slug)`, `MarkReadingPlanDayEvent(slug, dayNumber)`. `Start` et `MarkDay` remplacent `detail.userProgress` par la `ReadingPlanProgress` retournée et mettent à jour les drapeaux ; en échec, l'état de progression est conservé et l'erreur est remontée à l'UI.

### 5. Écrans et navigation

- `BibleReaderScreen({initialBook, initialChapter, translation})` : fournit `BibleReaderBloc` (via `getIt`) et `BibleBookmarksBloc` (chargé à l'ouverture). AppBar « Bible » avec sélecteur de traduction, actions recherche (ouvre `BibleSearchScreen(translationCode: ...)`) et plans de lecture (ouvre `ReadingPlansScreen`). Corps selon l'état : liste des livres groupés par `testament` (`AT`/`NT`, nom = `name ?? book`) → grille des chapitres → liste des versets avec en-tête « Livre chapitre », boutons précédent/suivant actifs selon `chapters`, icône marque-page par verset. `PopScope` permet de revenir chapitres → livres → page précédente. États chargement (shimmer/spinner), vide et erreur avec « Réessayer ».
- `BibleBookmarksScreen` : liste des `VerseRef` via `BibleBookmarksBloc`, état vide, erreur + « Réessayer » ; tap → `BibleReaderScreen(initialBook, initialChapter)`.
- `BibleSearchScreen(translationCode)` : champ de recherche + soumission, liste des résultats (référence + texte), bouton « Charger plus » si `results.length < total`, états initial / chargement / vide / erreur ; tap → `BibleReaderScreen(initialBook: verse.book, initialChapter: verse.chapter, translation: translationCode)`.
- `ReadingPlansScreen` : liste des plans (titre, description, durée, progression `completedCount/durationDays` et `currentDay`), états chargement / vide / erreur + « Réessayer » ; tap → `ReadingPlanDetailScreen(plan)`, puis `RefreshReadingPlansEvent` au retour.
- `ReadingPlanDetailScreen(plan)` : en-tête titre/description/durée, bouton « Commencer » si `userProgress == null`, liste des jours (`dayNumber`, `title`, `references` formatées `book chapters`, `notes`) avec action valider par jour lorsque le plan est démarré ; jours complétés grisés/cochés et non revalidables ; indicateur de chargement par action.
- `VerseOfTheDaySection` (widget de la feature `home` ou `bible/presentation/widget`) : carte avec référence, texte, action « Lire la Bible » → `BibleReaderScreen`. Intégrée à `HomeScreen` via un `BlocProvider<VerseOfTheDayBloc>` dans le `MultiBlocProvider`, déclenchée à l'ouverture et sur pull-to-refresh ; masquée si vide ou en échec. Ajouter les cas `bible` et `reading-plans` dans `_navigateToHeroCta`.
- Style : `MyPalette.of(context)` (`canvas`, `surface`, `text`, `muted`), `MyColors.primaryOrange`/`secondaryblue`, `GoogleFonts.roboto`, `flutter_screenutil` (design 360×690), comme `LibraryScreen` — aucune couleur en dur (exigence `dark-mode-ui`).

### 6. Vérification
- Tests service avec `MockClient` : une requête par endpoint, vérification de l'URL/querystring, du corps JSON (PUT marks, POST progress) et du parsing des réponses (tableaux, enveloppes `{data, meta}`, `ReadingPlanDetail`).
- Tests repository (mapping succès/échec) et blocs (`bloc_test` + `mocktail`) : sélection traduction/livre/chapitre, chapitre précédent/suivant, bascule marque-page succès/échec, recherche + pagination, démarrage plan, validation jour/erreur.
- Tests widget : états et interactions clés des écrans (livres → chapitres → versets, recherche, plans, verset du jour masqué en échec).
- `flutter analyze` et `flutter test` sur l'ensemble du projet.

## Risks / Trade-offs

- [Schéma OpenAPI de `GET /bible/{book}/{chapter}` erroné (forme « videos »)] → parser à la fois un tableau et une enveloppe `{data: [...]}` de `BibleVerse` ; valider contre l'API réelle via test de service et, si la forme diffère, ajuster uniquement le modèle/remote service.
- [Numérotation des jours de plan : OpenAPI montre `{day: 0}` en exemple alors que `ReadingPlanDay.dayNumber` est fourni] → envoyer `day = dayNumber` tel quel depuis l'UI et isoler le mapping dans le remote service ; vérifier sur l'API réelle pendant l'apply.
- [`GET /reading-plans` et `/bible/books` sans pagination] → volume attendu modéré (66 livres, quelques plans) ; `ListView.builder` pour rester fluide, pagination ajoutable plus tard sans changer les specs.
- [Appels réseau répétés à chaque chapitre/recherche] → états de chargement + bouton Réessayer ; pas de cache hors-ligne (non-goal) ; les erreurs 429 sont déjà traduites en `Failure` par `handlerRequestMapToDomain`.
- [`PUT /bible/marks` nécessite le jeton] → l'app impose l'authentification (`SessionSwitcher`) avant d'atteindre l'accueil ; l'intercepteur auth fournit le Bearer automatiquement.

## Migration Plan

Aucune migration de données. Déploiement additif : ajout du helper `putRequest`, de la feature `bible`, de la section accueil et des cas CTA. Rollback = retirer la section « Verset du jour », les cas CTA et le dossier `lib/feature/bible/` puis régénérer l'injection.

## Open Questions

- Forme exacte de la réponse de `GET /bible/{book}/{chapter}` et sémantique du champ `day` de `POST /reading-plans/{slug}/progress` (0-indexé ou `dayNumber`) : à confirmer contre le backend réel pendant l'apply ; le parsing et le mapping sont isolés pour ne pas impacter l'UI.
