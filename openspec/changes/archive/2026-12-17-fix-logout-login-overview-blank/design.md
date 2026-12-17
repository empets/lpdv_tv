## Context

Aujourd'hui, `MyApp` monte `OverviewScreen` comme route racine (`home`) et enveloppe `OverviewScreen` avec `MultiBlocProvider`. La session est vérifiée dans `HomeScreen.initState` (`_checkSession`) : sans token, `HomeScreen` remplace la route par `LoginScreen`; avec token, il crée en plus un `CategoriContentBloc` stocké dans un champ `late final _bloc`. L'écran Paramètres déconnecte avec `Navigator.pushAndRemoveUntil(LoginScreen, (route) => false)` et `LoginScreen` reconnecte avec `pushAndRemoveUntil(OverviewScreen, (route) => false)`.

Conséquences observables dans le code :

- La route racine et donc le `MultiBlocProvider` de `MyApp` sont détruits à la déconnexion ; `OverviewScreen` est reconstruit comme route autonome à la connexion, hors de l'enveloppe racine.
- `HomeScreen.dispose()` appelle `_bloc.close()` sur un `late final` qui peut ne jamais avoir été initialisé (cas sans token, ou disposition avant la fin de la lecture asynchrone du token) → `LateInitializationError` pendant le démontage de l'arbre.
- Les onglets de `OverviewScreen` sont tous montés d'office dans l'`IndexedStack`, y compris `LiveSreen` et ses lecteurs. `CustomVideoPlayer` initialise `late final Player`/`VideoController` de façon asynchrone et appelle `_player.dispose()` sans vérifier l'initialisation ; la même erreur peut survenir au démontage de l'onglet pendant la déconnexion, et l'initialisation peut continuer après `dispose`.
- Une exception dans `dispose()` pendant le démontage des routes peut interrompre le nettoyage des éléments inactifs et laisser l'UI suivante (nouvel `OverviewScreen` après reconnexion) vide.

Le stockage des tokens (`AuthTokenStorage`) et les blocs de login/logout existent déjà ; il n'y a pas de gestion centralisée de l'état de session.

## Goals / Non-Goals

**Goals:**
- Avoir une seule source de vérité de session au niveau racine (`MyApp`) qui choisit entre `LoginScreen` et `OverviewScreen`.
- Supprimer la navigation auth depuis `HomeScreen`, `LoginScreen` et `ParametresScreen` au profit d'un signal de session.
- Garantir une reconstruction propre d'`OverviewScreen` après connexion et un chargement des données Home avec le nouveau token.
- Sécuriser la libération des blocs/lecteurs asynchrones lors des transitions de session.

**Non-Goals:**
- Changer les endpoints API, les contrats OpenAPI ou le format des tokens.
- Modifier le comportement visuel des écrans ou la logique métier des onglets.
- Réécrire le système de navigation de l'application ni introduire `go_router` pour l'ensemble des écrans.
- Revoir la stratégie de refresh token au-delà de ce qui est nécessaire pour ne pas casser les transitions de session.

## Decisions

### 1. Contrôleur de session racine (`SessionController` / `ValueNotifier<SessionStatus>`)

Créer un petit contrôleur d'état de session accessible depuis `MyApp` (par exemple un `ChangeNotifier`/`ValueNotifier` fourni via `getIt` ou injecté dans `MyApp`) exposant `SessionStatus.authenticated` / `SessionStatus.unauthenticated` et les transitions `onLoginSuccess()` / `onLogoutSuccess()`.

- Le statut initial est résolu au démarrage par lecture de `AuthTokenStorage.getAccessToken()` (écran de chargement/splash le temps de la lecture, ou `FutureBuilder` racine).
- `MyApp` choisit la racine via le contrôleur : `LoginScreen` si non authentifié, `OverviewScreen` si authentifié. Chaque transition change la clé de sous-arbre (`ValueKey`) pour forcer une reconstruction complète.
- `LoginScreen` appelle `onLoginSuccess()` après un login réussi ; le succès sauvegarde déjà les tokens (`AuthRepositoryImpl`), donc la reconstruction d'`OverviewScreen` lit le nouveau token.
- `ParametresScreen` écoute `LogoutBloc` : en succès (`loggedOut`), il notifie `onLogoutSuccess()` ; la racine affiche `LoginScreen` et libère `OverviewScreen`.
- Alternative écartée : continuer avec `Navigator.pushAndRemoveUntil`. Cela laisse la session dispersée dans les écrans et recrée `OverviewScreen` hors de l'enveloppe racine.

### 2. Supprimer la logique de session de `HomeScreen`

Supprimer `_storage`, `_checkSession()` et le champ `_bloc` dupliqué de `HomeScreen`. Le chargement des contenus reste porté par les `BlocProvider` du `build` (comme aujourd'hui) et l'accès à Home n'est possible que depuis la branche authentifiée de la racine. `HomeScreen` devient ainsi un widget sans effet de bord de navigation et sans `late final` non initialisé.

### 3. Garder `OverviewScreen` monté uniquement pendant la session

`OverviewScreen` reste l'`IndexedStack` Home / En direct / Compte. Après déconnexion puis reconnexion, un nouvel `OverviewScreen` est créé (nouvelle clé de branche), donc `_currentIndex` repart à 0 et les blocs des onglets sont recréés et relancent leurs requêtes.

### 4. Sécuriser la libération des resources asynchrones

Pour `CustomVideoPlayer` :
- rendre `Player? _player` et `VideoController? _controller` nullables (ou utiliser un booléen `_disposed`/`_initialized`), créer les ressources seulement après vérification `mounted` ;
- après chaque `await` d'initialisation, vérifier `mounted` et libérer immédiatement le `Player` créé si le widget a été démonté entre-temps ;
- dans `dispose()`, annuler timers et abonnements, puis libérer `_player` seulement s'il a été créé.

Appliquer le même principe aux autres composants initialisés asynchronement dans les onglets (blocs créés avant/après un `await`, contrôleurs, abonnements). Aucun `dispose()` ne doit lire un `late final` potentiellement non initialisé.

### 5. Nettoyage des navigations manuelles

- `LoginScreen`: retirer `Navigator.pushAndRemoveUntil(OverviewScreen)` au profit de `onLoginSuccess` (callback ou lecture du contrôleur). Le `BlocListener` continue d'afficher les erreurs et l'alerte de succès si l'écran est encore monté.
- `ParametresScreen`: retirer `Navigator.pushAndRemoveUntil(LoginScreen)`; notifier la session à la réussite de `LogoutBloc`.
- `RegisterScreen` peut rester sur son flux actuel dans un premier temps ou utiliser le même signal de session ; à harmoniser si le changement le permet sans élargir le périmètre.
- `HomeScreen`: plus aucune navigation vers `LoginScreen`.
- `SplashScreen`: peut être réutilisé/alimenté par l'état de session si nécessaire ; sinon le chargement initial est géré dans `MyApp`.

## Risks / Trade-offs

- **[Risque] Course entre l'enregistrement des tokens et la reconstruction d'`OverviewScreen`** → le callback de succès n'est déclenché qu'après `await` de la sauvegarde dans `AuthRepositoryImpl`; conserver cet ordre et lire le token de façon synchrone dans l'état de session.
- **[Risque] Requêtes en vol de l'ancienne session qui reviennent en 401 et appellent `_refresh()`/`clear()` après la reconnexion** → lors du démontage, les blocs ferment et les réponses tardives sont ignorées par les widgets ; vérifier que l'intercepteur ne supprime pas des tokens plus récents (comparer ou ignorer les réponses d'une session précédente si nécessaire).
- **[Risque] Régression visuelle sur `LiveSreen`/`CustomVideoPlayer`** → tester la déconnexion pendant la lecture/initialisation d'un direct et vérifier l'absence d'exception dans les logs.
- **[Risque] Perte d'état dans l'`IndexedStack` au changement de session** → voulu : une nouvelle session repart d'un état propre.
- **[Risque] `getIt` contient des singletons non réinitialisés** → les blocs sont des factories ; ne pas fermer les use cases/repositories partagés. Le contrôleur de session ne doit pas recréer `GetIt`.
