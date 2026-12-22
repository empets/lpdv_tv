# Tasks — overview-pull-to-refresh

## 1. Signal de rafraîchissement et onglet Accueil

- [x] 1.1 Créer `lib/core/refresh/refresh_trigger_listener.dart` (`RefreshTriggerListener` : `ValueListenable<int>? trigger` + `void Function(BuildContext) onRefresh`, abonnement/désabonnement et gestion de `didUpdateWidget`) et vérifier avec `flutter test test/core/refresh/refresh_trigger_listener_test.dart` (déclenchement, changement de trigger, absence de trigger)
- [x] 1.2 Modifier `lib/screen_overview.dart` : créer trois `ValueNotifier<int>` (Accueil, En direct, Compte), les passer en paramètre optionnel `refreshTrigger` aux trois écrans, incrémenter uniquement celui de `_currentIndex` dans `onRefresh`, puis les libérer dans `dispose` ; vérifier la compilation et le câblage par un test widget ciblé de l'`OverviewScreen` (dépendances `getIt` mockées) montrant qu'un refresh de l'onglet Accueil n'incrémente pas les signaux En direct/Compte
- [x] 1.3 Modifier `lib/feature/home/presentation/page/home_screen.dart` : ajouter `refreshTrigger` optionnel, placer `RefreshTriggerListener` sous le `MultiBlocProvider`, relancer `FetchHomeHeroSlides`, `CategorieContentEvent.fetchContent(null)`, `FetchBooksEvent`, `FetchPopularContentEvent`, `FetchUpcomingEventsEvent`, `FetchLiveStreamsEvent` et `FetchIntervenantsEvent`, et ajouter `AlwaysScrollableScrollPhysics` au `SingleChildScrollView` ; vérifier avec un test widget ciblé (usecases/BLoC mockés via `getIt`) que chaque rechargement est déclenché et que le geste fonctionne sur contenu court
- [x] 1.4 Vérifier que l'ajout du listener ne change pas les chargements initiaux de l'accueil ni son utilisation sans `refreshTrigger` (`flutter test test/feature/home`)

## 2. Onglet En direct

- [x] 2.1 Modifier `lib/feature/live/live_screen.dart` : ajouter `refreshTrigger` optionnel, écouter le signal dans le `State` (abonnement/désabonnement, mise à jour dans `didUpdateWidget`), recharger `LiveStreamsBloc` et les rappels via `_loadReminders()` uniquement quand l'onglet est actif, et ajouter `AlwaysScrollableScrollPhysics` au `SingleChildScrollView` de `_fillBody` ; vérifier avec un test widget ciblé que le rafraîchissement ajoute `FetchLiveStreamsEvent` et `FetchLiveRemindersEvent` (connecté) ou seulement le catalogue (sans jeton) et fonctionne en état vide/erreur
- [x] 2.2 Vérifier que le rechargement existant au passage sur l'onglet actif et les tests En direct restent fonctionnels (`flutter test test/feature/live`)

## 3. Onglet Compte

- [x] 3.1 Modifier `lib/feature/auth/presentation/page/parametres_screen.dart` : ajouter `refreshTrigger` optionnel et envelopper `_ParametresView` avec `RefreshTriggerListener` pour ajouter `ProfileSettingsLoadRequested` au `ProfileSettingsBloc` sans toucher à `LogoutBloc` ; vérifier avec un test dans `test/feature/auth/parametres_screen_test.dart` que l'incrémentation du trigger ajoute un rechargement du profil sans déclencher de déconnexion
- [x] 3.2 Vérifier que les usages autonomes de `ParametresScreen` restent inchangés (`flutter test test/feature/auth/parametres_screen_test.dart test/feature/auth/logout_session_test.dart` et cas Notifications ciblé)

## 4. Intégration et vérifications finales

- [x] 4.1 Relire le câblage des trois onglets et vérifier par les tests ciblés que chaque onglet relance ses requêtes via son signal, que les onglets masqués ne sont pas notifiés et que le geste est disponible sur les trois onglets
- [x] 4.2 Exécuter `flutter analyze` sur l'ensemble du projet et corriger toute erreur introduite (0 erreur attendue)

## Workflow follow-up

- Archiver le changement après validation des exigences de revue du projet.
- Vérifier le résultat archivé.
