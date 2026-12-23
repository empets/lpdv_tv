# Proposal — bible-reader-reading-plans

## Why

L'application LPDV TV propose déjà les contenus vidéo, le direct, la librairie et les notifications, mais aucun espace biblique : les utilisateurs ne peuvent ni lire la Bible, ni rechercher un verset, ni suivre un plan de lecture, alors que l'API mobile expose déjà tous les endpoints `/bible/*` et `/reading-plans/*`. Ajouter cette story complète l'offre spirituelle de l'app et valorise l'API existante sans nouveau backend.

## What Changes

- **Nouvelle feature Clean Architecture `lib/feature/bible/`** (domaine / data / presentation / injection) suivant les conventions des features `library` et `live`.
- **Lecteur biblique** : sélection de traduction (`GET /bible/translations`), catalogue des livres groupés par testament (`GET /bible/books`), choix des chapitres (`GET /bible/{book}/chapters`), lecture des versets (`GET /bible/{book}/{chapter}`) avec navigation chapitre précédent / suivant.
- **Verset du jour** : carte sur l'écran d'accueil (`GET /bible/verse-of-the-day`) et rappel en tête du lecteur.
- **Recherche biblique** : recherche de versets (`GET /bible/search`) avec pagination « Charger plus ».
- **Marque-pages** : liste des signets de l'utilisateur (`GET /bible/marks`) et bascule marquer / retirer un verset (`PUT /bible/marks`).
- **Plans de lecture** : liste des plans avec progression (`GET /reading-plans`), détail d'un plan (`GET /reading-plans/{slug}`), démarrage (`POST /reading-plans/{slug}/start`) et validation d'un jour (`POST /reading-plans/{slug}/progress`).
- **Points d'entrée** : section « Verset du jour » avec action « Lire la Bible » sur `HomeScreen`, et prise en charge des CTA de slide `/bible` et `/reading-plans` dans `_navigateToHeroCta`.
- **Ajout d'un helper `putRequest`** dans `lib/core/model/api/request_handler/api_request.dart` (aucun helper PUT n'existe aujourd'hui) pour `PUT /bible/marks`.

## Capabilities

### New Capabilities

- `bible-reader`: lecture de la Bible de bout en bout (traductions, livres, chapitres, versets, navigation et verset du jour) et points d'entrée depuis l'accueil.
- `bible-search`: recherche de versets dans une traduction avec pagination des résultats.
- `bible-bookmarks`: lecture des marque-pages bibliques de l'utilisateur connecté et bascule d'un marque-page sur un verset.
- `reading-plans`: consultation des plans de lecture, détail des jours, démarrage d'un plan et suivi de la progression.

### Modified Capabilities

<!-- Aucune : aucune spec existante ne couvre la Bible ni les plans de lecture. -->

## Impact

- `lib/feature/bible/` : nouvelle feature (entités freezed, modèles JSON, remote service, repository, usecases, blocs, pages et widgets).
- `lib/core/model/api/request_handler/api_request.dart` : ajout de `putRequest<T>` (ou réutilisation équivalente) pour `PUT /bible/marks`.
- `lib/feature/home/presentation/page/home_screen.dart` : section « Verset du jour » et cas CTA `bible` / `reading-plans`.
- `lib/core/injection/injection_container.config.dart` : régénération via `build_runner` (injectable).
- API consommées : `/bible/translations`, `/bible/books`, `/bible/{book}/chapters`, `/bible/{book}/{chapter}`, `/bible/search`, `/bible/verse-of-the-day`, `/bible/marks` (GET/PUT, authentifié), `/reading-plans`, `/reading-plans/{slug}`, `/reading-plans/{slug}/start`, `/reading-plans/{slug}/progress`.
- Aucune nouvelle dépendance ; réutilise `http`, `freezed`, `injectable`, `flutter_bloc`, `dartz` et les helpers `getRequest`/`postRequest`/`handlerRequestMapToDomain`.
- Tests : `test/feature/bible/` (remote service, repository, blocs, pages/widgets) et test de service pour `putRequest`.
- Hors périmètre (non-goals) : audio de chapitre, vidéos YouTube par livre, références croisées, dictionnaire, Strong, cartes, surlignages et notes, cache hors-ligne, achat de plans.
