# Design — overview-pull-to-refresh

## Context

Voir `proposal.md` — Why.

- `OverviewScreen` (`lib/screen_overview.dart`) contient un `RefreshIndicator` dont `onRefresh` est vide, au-dessus d'un `IndexedStack` de trois onglets montés en permanence : `HomeScreen`, `LiveSreen` et `ParametresScreen`.
- `HomeScreen` crée ses BLoC via `getIt` dans un `MultiBlocProvider` et déclenche les chargements initiaux dans les `create` (hero, catégories, bibliothèque, populaires, événements à venir, teaser direct, intervenants).
- `LiveSreen` possède ses BLoC (`LiveStreamsBloc`, `LiveRemindersBloc`) dans son `State` et recharge déjà lors du passage à l'onglet actif ; les rappels ne sont demandés que si un jeton d'accès existe.
- `ParametresScreen` crée `ProfileSettingsBloc` via `getIt` et déclenche `ProfileSettingsLoadRequested` dans `create` ; ses tests et usages autonomes existent (`test/feature/auth/parametres_screen_test.dart`, `logout_session_test.dart`, `notification_screen_test.dart`).
- Les `SingleChildScrollView` de l'accueil et de l'onglet En direct n'ont pas de `AlwaysScrollableScrollPhysics` ; le `ListView` du compte en a déjà. Le geste doit rester possible même si le contenu est plus court que l'écran.

## Goals / Non-Goals

**Goals:**
- Relancer les requêtes de l'onglet visible uniquement, via les événements existants des BLoC.
- Préserver l'état des onglets et des BLoC (pas de recréation de l'arbre ni perte de navigation/scroll).
- Rester rétrocompatible avec les écrans utilisés seuls (paramètre de refresh optionnel).
- Permettre de tester le déclenchement sans dépendre du réseau.

**Non-Goals:**
- Modifier les BLoC, usecases, services ou contrats API.
- Ajouter un rafraîchissement automatique périodique ou un cache.
- Recharger les onglets masqués en arrière-plan.

## Decisions

### 1. Trois signaux de refresh dédiés dans `OverviewScreen`

`_OverviewScreenState` crée trois `ValueNotifier<int>` (`_homeRefresh`, `_liveRefresh`, `_accountRefresh`), les passe aux écrans via un paramètre optionnel `refreshTrigger`, et les libère dans `dispose`.

`onRefresh` incrémente uniquement le notifier correspondant à `_currentIndex` puis retourne un `Future<void>` complété. Chaque écran écoute son notifier et redéclenche ses chargements.

- **Pourquoi** : chaque écran reçoit un signal explicite sans dépendre du contexte parent ; seul l'onglet actif est notifié, ce qui évite les requêtes inutiles des onglets masqués.
- **Alternatives écartées** :
  - recréer les écrans via une clé (`ValueKey`) : simple mais détruit l'état, le scroll et les BLoC de l'onglet ;
  - un unique notifier diffusé aux trois écrans avec filtrage par l'écran : nécessite un état « actif » supplémentaire et risque des requêtes masquées ;
  - des `GlobalKey` vers les `State` privés : couplage fort et méthodes publiques artificielles.

### 2. Un petit widget d'écoute réutilisable

Créer `RefreshTriggerListener` (par exemple sous `lib/core/refresh/refresh_trigger_listener.dart`) : widget stateful prenant `ValueListenable<int>? trigger` et `void Function(BuildContext context) onRefresh`, qui s'abonne dans `initState`, gère `didUpdateWidget` et se désabonne dans `dispose`.

- `HomeScreen` ajoute `refreshTrigger` optionnel et enveloppe son contenu, **à l'intérieur** du `MultiBlocProvider`, avec ce listener qui lit les BLoC via `context.read` et ajoute les événements de rechargement.
- `ParametresScreen` ajoute `refreshTrigger` optionnel et enveloppe `_ParametresView` de la même manière pour ajouter `ProfileSettingsLoadRequested`.
- `LiveSreen` ajoute `refreshTrigger` optionnel et peut écouter directement dans son `State` (elle possède déjà `_streamsBloc` et `_remindersBloc`), en ne réagissant que si `widget.isActive` est vrai.
- Le listener se place sous les providers pour que `context.read` résolve les BLoC ; sans trigger fourni, il ne s'abonne à rien et les écrans autonomes restent inchangés.

### 3. Événements relancés par écran

- **Accueil** : `FetchHomeHeroSlides`, `CategorieContentEvent.fetchContent(null)`, `FetchBooksEvent`, `FetchPopularContentEvent`, `FetchUpcomingEventsEvent`, `FetchLiveStreamsEvent` (bloc teaser de l'accueil), `FetchIntervenantsEvent`.
- **En direct** : `FetchLiveStreamsEvent` du `LiveStreamsBloc` (qui recharge aussi les compteurs de spectateurs) puis `_loadReminders()` (donc `FetchLiveRemindersEvent` uniquement si un jeton est stocké).
- **Compte** : `ProfileSettingsLoadRequested` ; aucun événement de déconnexion ni de sauvegarde.

### 4. Geste toujours disponible et fin de l'indicateur

- Ajouter `physics: const AlwaysScrollableScrollPhysics()` au `SingleChildScrollView` de `HomeScreen` et à celui de `_fillBody` dans `LiveSreen` ; le `ListView` de `ParametresScreen` le possède déjà.
- `onRefresh` complète dès que les événements sont émis ; la progression est ensuite portée par les états de chargement existants des BLoC (shimmers, indicateurs, états de chargement). Attendre la fin de chaque requête nécessiterait d'observer les flux de tous les BLoC et de gérer timeouts/erreurs pour un bénéfice limité.

### 5. Tests

- Tests ciblés par écran avec un `ValueNotifier<int>` et des BLoC/usecases mockés via `getIt` : vérifier qu'une incrémentation déclenche les événements/requêtes attendus et qu'aucune incrémentation ne déclenche rien.
- Test du `ProfileSettingsLoadRequested` sur `ParametresScreen` en réutilisant les mocks de `test/feature/auth/parametres_screen_test.dart`.
- Vérifier qu'aucun comportement existant ne change (navigation Paramètres, déconnexion, chargements initiaux) et que `flutter analyze` reste sans erreur.

## Risks / Trade-offs

- [Le listener de l'accueil est placé au mauvais niveau et ne trouve pas les BLoC] → le placer comme enfant direct du `MultiBlocProvider`, au-dessus du `BlocListener` existant, et couvrir par un test widget.
- [Le geste ne se déclenche pas sur un contenu court] → `AlwaysScrollableScrollPhysics` sur les trois onglets + test avec état vide/erreur.
- [Requêtes masquées déclenchées par erreur] → trois notifiers distincts et garde `isActive` côté En direct ; test vérifiant qu'un refresh Accueil n'incrémente pas les autres signaux.
- [L'indicateur de refresh disparaît avant la fin du réseau] → les BLoC affichent leurs états de chargement existants ; comportement accepté et documenté.
- [Doublon d'événements au changement d'onglet] → le pull ne notifie que l'onglet visible ; le rechargement existant à l'activation de l'onglet En direct est conservé.

## Migration Plan

Aucune migration. Modification localisée aux écrans et ajout d'un widget utilitaire + tests ; rollback en retirant les paramètres `refreshTrigger`, le listener et `AlwaysScrollableScrollPhysics`, et en remettant `onRefresh` vide.

## Open Questions

- Aucune question bloquante.
