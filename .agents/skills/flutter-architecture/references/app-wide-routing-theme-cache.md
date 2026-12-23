# App-wide, routing, theme, cache, logging

## Bootstrap (`main*.dart`)

Sequence identique pour chaque environnement :

```dart
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  AppConfig.setup(Environment.development); // staging / production
  await configureDependencies();
  Bloc.observer = const SimpleBlocObserver();
  runApp(const MyApp());
}
```

- `main.dart` = development, `main_staging.dart` = staging,
  `main_production.dart` = production. `AppConfig.setup` choisit la `baseUrl`.
- Les URLs sensibles passent par `--dart-define=API_BASE_URL=...` et
  `String.fromEnvironment`; les cles Firebase ne sont **jamais** codees en dur
  dans le depot (utiliser `--dart-define` ou fichiers de config ignores).
- Si un plugin natif doit etre initialise avant `runApp` (ex. lecteur media),
  le faire apres `ensureInitialized` et avant `configureDependencies`.
- Initialisation non critique (Firebase, analytics) : l'echec ne doit pas
  empecher l'app de demarrer (`try/catch` silencieux ou log sanitisé).

## Session et etat global

- `SessionController extends ChangeNotifier` : source de verite unique
  (`SessionStatus.authenticated/unauthenticated`, `isResolved`), initialise
  depuis `AuthTokenStorage`.
- Expose via `SessionScope` (`InheritedNotifier`) ; le `SessionSwitcher`
  racine choisit entre `loadingBuilder`, `unauthenticatedBuilder`
  (login) et `authenticatedBuilder`.
- Les ecrans appellent `onLoginSuccess()`/`onLogoutSuccess()` au lieu de
  gerer la pile de navigation eux-memes.
- Meme pattern pour `ThemeController` et `ConnectivityController`.
- Les BLoC racine (gates, badges globaux) sont crees dans `my_app.dart` avec
  `getIt<UseCase>()`, fournis via `BlocProvider.value`, fermes dans
  `dispose()`.

## Routing

- Navigation imperative : `Navigator.push(MaterialPageRoute(...))` /
  `Navigator.pushNamed` selon besoin. Pas de `go_router`.
- Widgets "gate" au-dessus de l'app pour les blocages transverses
  (mise a jour obligatoire, nouveautes) : le gate ecoute un BLoC et pousse/retire
  une route via un `GlobalKey<NavigatorState>`.
- Les listeners qui naviguent verifient `context.mounted` et
  `ModalRoute.of(context)?.isCurrent == true` (`context.isCurrentRoute`).

## Theme

- Un seul systeme de palette : `AppColors` (couleurs brutes) +
  `AppPalette` (tokens resolus clair/sombre via `AppColors.of(context)`).
- `AppTheme.light` / `AppTheme.dark` construits a partir de la palette et
  exposes a `MaterialApp(theme:, darkTheme:, themeMode:)`.
- `ThemeController extends ChangeNotifier` persiste `ThemeMode` en
  `SharedPreferences` via `AppThemeStorage` (lecture/ecriture fail-open).
- `ThemeScope` + `ListenableBuilder` pour reconstruire `MaterialApp`.
- Ne pas utiliser `Color(0xFF...)` ni `Colors.x` directement dans les ecrans;
  passer par les tokens `AppPalette`.

## Cache et stockage

- `SharedPreferences` : donnees non sensibles (preferences, drapeaux,
  dernier element vu). Un storage par domaine, `@lazySingleton`, methodes
  `try/catch` retournant `null`/valeur par defaut.
- `FlutterSecureStorage` : tokens (`AuthTokenStorage`).
- Cle de stockage : prefixee et stable (`appThemeMode`, `dismissedAppVersion`).
- Ne pas exposer de `SharedPreferences` brut aux widgets/BLoC.

## Logging

- `dart:developer` `log(message, name: '...')`; observer global
  `SimpleBlocObserver` (create/event/change/error/close).
- **Interdit** : logger les headers `Authorization`, les tokens, le corps
  complet d'une requete, ou un `curl` reconstruit avec headers. Log autorise :
  methode HTTP, URL (sans query sensible), code de statut.
- Logger centralise dans `core/logging/app_logger.dart` (ou equivalent);
  desactiver les logs verbeux en release (`kReleaseMode`).
