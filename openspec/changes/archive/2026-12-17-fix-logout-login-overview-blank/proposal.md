## Why

Après une déconnexion depuis l'écran Paramètres puis une nouvelle connexion, l'écran `OverviewScreen` peut s'afficher vide (contenu et onglets absents). La transition de session détruit la route racine et les écrans montés (dont les onglets de `IndexedStack`) tout en déclenchant des vérifications de session et des libérations asynchrones non sûres, ce qui laisse l'arbre de widgets dans un état incohérent au retour sur l'application authentifiée.

## What Changes

- Centraliser l'état de session au niveau racine de l'application (`MyApp`) : afficher `LoginScreen` ou `OverviewScreen` selon la session, sans `pushAndRemoveUntil` ni `pushReplacement` depuis les écrans enfants.
- Après déconnexion réussie, supprimer les tokens et basculer la racine vers `LoginScreen` ; après connexion réussie, basculer la racine vers un `OverviewScreen` neuf et fonctionnel.
- Supprimer la vérification de session et le `CategoriContentBloc` dupliqué dans `HomeScreen` (champ `late final _bloc` non initialisé pouvant provoquer une `LateInitializationError` au `dispose`).
- Rendre la libération des lecteurs vidéo/directs (`CustomVideoPlayer`) sûre lorsque l'initialisation asynchrone n'est pas terminée : annuler l'initialisation en cours et ne libérer que les ressources effectivement créées.
- Garantir que `OverviewScreen` et ses onglets (Home, En direct, Compte) se reconstruisent et chargent leurs données après chaque connexion, y compris après une déconnexion.
- Aligner la spécification de déconnexion et de restauration de session sur ce comportement.

## Capabilities

### New Capabilities

Aucune.

### Modified Capabilities

- `mobile-authentication`: la session est portée par la racine de l'application ; la déconnexion et la connexion basculent entre `LoginScreen` et `OverviewScreen` sans navigation manuelle depuis les écrans enfants, et la session restaurée affiche l'application authentifiée.
- `profile-api`: la déconnexion réussie ramène à `LoginScreen` via l'état de session racine (et non `pushAndRemoveUntil`), sans erreur de libération des écrans.
- `home-catalog`: l'écran d'accueil authentifié charge ses contenus à chaque entrée dans une session active, y compris juste après une reconnexion ; l'absence de session est gérée par la racine et non par `HomeScreen`.

## Impact

- `lib/my_app.dart`, `lib/screen_overview.dart`, `lib/feature/auth/presentation/page/login_screen.dart`, `lib/feature/auth/presentation/page/parametres_screen.dart`, `lib/feature/home/presentation/page/home_screen.dart`.
- `lib/feature/home/presentation/page/widget/custome_moove_player.dart` et éventuels widgets de lecture montés dans les onglets.
- Nouveau composant/état de session racine (par exemple `SessionGate`/`SessionController` basé sur `AuthTokenStorage`).
- Pas de changement d'API backend, de contrat OpenAPI ni de dépendance externe.
