# Design — app-dark-mode

## Context

Voir `proposal.md` — Why.

État observé :

- `lib/my_app.dart` définit déjà `theme`, `darkTheme` et `themeMode: ThemeMode.system`, avec `GoogleFonts.robotoTextTheme`, `MyPalette.light/dark` pour `scaffoldBackgroundColor` et un `ColorScheme.fromSeed` basique. Aucun contrôle utilisateur ni persistance n'existe.
- `lib/core/app_color/app_color.dart` contient `MyColors` et `MyPalette` (`canvas`, `surface`, `text`, `muted`, `border`) ; `MyPalette.of(context)` résout selon `Theme.of(context).brightness`. `MyPalette.dark` utilise les bleus de marque (`primaryBlue` canvas, `secondaryblue` surface).
- Une seconde palette legacy existe dans `lib/core/constat/app_colors.dart` (`AppColors`/`AppPalette`) et n'est utilisée que par `lib/feature/auth/presentation/page/login_screen.dart` (`RoundIconButton`) et `lib/core/cutome_widgets/production_form_customer.dart`, avec des valeurs sombres différentes de `MyPalette`.
- Couleurs fixes claires restantes dans des zones thématisées : `screen_overview.dart` (`Color(0xFFF4F5F7)`), `live_screen.dart` (Scaffold/AppBar `0xFFF4F5F7`), `register_screen.dart` (`ColorScheme.light` pour le date picker), `widget_view.dart` (`CustomRefreshIndicator` fond blanc, texte noir par défaut), `home_screen.dart` (`Color(0xFF8A8A8A)`, fallback `Colors.black`), ombres noires de `parametres_screen.dart` et `intervenant_detail_screen.dart`.
- Les couleurs sur images/médias (dégradés noirs, textes blancs, contrôles du lecteur, badges glass) et les couleurs sémantiques/marques sont intentionnelles et ne doivent pas être remplacées par la palette de surface.
- `shared_preferences` est déjà une dépendance ; `FeatureUpdateSeenStorage` fournit le pattern de stockage local avec `SharedPreferences` injectable pour les tests.

## Goals / Non-Goals

**Goals:**
- Choix Système / Clair / Sombre dans Compte, persisté, appliqué immédiatement à tout le widget tree.
- Une seule palette canonique (`MyPalette`) et des thèmes Material complets pour les composants standard.
- Audit exhaustif des écrans/widgets : zéro surface ou texte clair fixe dans les zones thématisées ; conservation des overlays média et couleurs sémantiques.
- Tests automatisés du contrôleur, du stockage, du sélecteur et de composants clés en clair et sombre.

**Non-Goals:**
- Thème AMOLED noir pur, palettes multiples ou thème par écran.
- Modification des comportements métier, navigation, API, BLoC, contrats de données ou dépendances (`shared_preferences` déjà présent).
- Re-design graphique complet ou changement des couleurs de marque/sémantiques.

## Decisions

### 1. Contrôleur de thème, stockage et scope

Créer sous `lib/core/theme/` :

- `app_theme_storage.dart` : `AppThemeStorage` avec clé `appThemeMode` dans `SharedPreferences`, valeurs `system` / `light` / `dark`. Lecture/écriture tolérantes aux erreurs ; constructeur accepte `SharedPreferences?` pour les tests. Pas d'annotation `@lazySingleton` afin d'éviter de régénérer `injection_container.config.dart` ; l'instance est créée par la racine comme `SessionController`/`ConnectivityController`.
- `theme_controller.dart` : `ThemeController extends ChangeNotifier` exposant `ThemeMode themeMode` (défaut `ThemeMode.system`), `Future<void> load()` et `Future<void> setThemeMode(ThemeMode mode)`. `setThemeMode` met à jour l'état et notifie immédiatement puis persiste. `load()` lit le stockage et notifie si la valeur diffère.
- `theme_scope.dart` : `ThemeScope extends InheritedNotifier<ThemeController>` avec `maybeOf(BuildContext)`, sur le modèle de `SessionScope` ; placé au-dessus de `MaterialApp` dans `MyApp` pour être accessible depuis les routes.
- Démarrage sans flash : `main.dart` crée `ThemeController(storage: AppThemeStorage())`, `await load()`, puis `runApp(MyApp(themeController: controller))`. `MyApp` accepte `ThemeController?` optionnel ; s'il est absent (tests/instanciation directe), il en crée un et lance `load()` sans bloquer. Il ne dispose que du contrôleur qu'il possède.
- `MyApp.build` enveloppe `MaterialApp` dans `ThemeScope` et un `ListenableBuilder(listenable: controller)` qui fournit `theme`, `darkTheme` et `themeMode: controller.themeMode`.

**Alternatives écartées** : `ValueNotifier<ThemeMode>` seul (pas de logique de persistance testable) ; ajout dans `getIt` avec codegen (inutile pour un objet de cycle de vie racine) ; `StatefulWidget` local dans `ParametresScreen` (ne peut pas piloter `MaterialApp`).

### 2. Thèmes Material centralisés (`AppTheme`)

Créer `lib/core/theme/app_theme.dart` avec `AppTheme.light` et `AppTheme.dark` (getters ou méthodes construisant `ThemeData`) :

- Conserver les bases actuelles (`GoogleFonts.robotoTextTheme`, `primaryColor`, `scaffoldBackgroundColor` = `palette.canvas`) et construire un `ColorScheme.fromSeed` avec `brightness` explicite, `seedColor: MyColors.primaryOrange` (ou bleu selon rendu) et surcharges `primary`, `surface`, `onSurface`, `outline`, `error`.
- Ajouter les thèmes de composants pour que les widgets Material non personnalisés suivent le thème : `appBarTheme` (fond `palette.canvas`/`surface`, foreground `palette.text`, `systemOverlayStyle` selon la luminosité), `bottomNavigationBarTheme`, `bottomSheetTheme` (fond `palette.surface`, forme arrondie, drag handle), `dialogTheme` (fond `palette.surface`, titre/contenu `palette.text`), `inputDecorationTheme` (fill `palette.surfaceAlt`, bordures `palette.border`, texte/hint `palette.text`/`palette.muted`), `cardTheme`, `listTileTheme`, `dividerTheme`, `switchTheme`, `radioTheme`, `snackBarTheme`.
- Les écrans qui posent déjà leurs propres `AppBar`/`Scaffold` utilisent `MyPalette.of(context)` ; les composants Material héritent du thème.
- `AppTheme` centralise aussi `SystemUiOverlayStyle` (icônes claires en sombre, sombres en clair), appliqué via `AppBarTheme.systemOverlayStyle` et/ou `SystemChrome.setSystemUIOverlayStyle` lors du changement de mode.

### 3. Étendre et unifier `MyPalette`

Étendre `MyPalette` avec les tokens nécessaires pour supprimer les valeurs fixes et la palette parallèle :

- `brightness` / `isDark` pour les rares cas qui doivent construire un `ColorScheme` (ex. date picker).
- `surfaceAlt` : fond des champs/formulaires (clair `AppColors.backgroundAlt1` ≈ `0xFFF9FAFB`, sombre dérivé `0xFF12306B`).
- `shadow` : ombre des cartes (clair noir faible alpha, sombre transparent pour éviter les halos sur fond sombre).
- `divider` : séparateurs (clair `border`, sombre `border` avec transparence ou blanc 16 %).
- `MyPalette.dark` conserve la direction bleu nuit ; ajuster `muted`/`border` si le contraste mesuré sur `surface`/`canvas` est insuffisant.

Migrer `production_form_customer.dart` (`AppColors.of(context)` → `MyPalette.of(context)` pour `onSurface`, `muted`, `outline`, `surfaceAlt` ; rouge sémantique via `MyColors.primaryRed`) et `login_screen.dart` (`RoundIconButton` : `palette.surface`, `palette.border`, `palette.text`). `register_screen.dart` remplace `ColorScheme.light` du date picker par un `ColorScheme.fromSeed` avec la `brightness` active. `app_colors.dart` reste legacy sans usage dans les écrans ; aucune nouvelle référence ne doit y être ajoutée.

### 4. Sélecteur de thème dans Compte

Dans `lib/feature/auth/presentation/page/parametres_screen.dart` :

- Ajouter dans la section « Préférences », après « Notifications », une tuile `Thème` (titre exact « Thème », sous-titre = mode courant « Système » / « Clair » / « Sombre »).
- Étendre `_SettingsTile` avec un paramètre optionnel `IconData? materialIcon` (ou `Widget? leading`) pour afficher `Icons.brightness_6_rounded`/`Icons.dark_mode_rounded` sans ajouter d'asset SVG ; conserver l'icône SVG existante pour les autres tuiles.
- Lire `ThemeScope.maybeOf(context)` ; le sous-titre se met à jour automatiquement grâce à l'`InheritedNotifier`. Si le scope est absent (écrans testés seuls), afficher le mode « Système » et ne pas planter (action sans effet ou ouverture en lecture seule) — les tests du sélecteur fourniront un `ThemeScope`.
- Au tap : `showModalBottomSheet<ThemeMode>` avec fond `palette.surface`, coins arrondis, `SafeArea`, titre « Thème de l'application » et trois options `RadioListTile<ThemeMode>` « Système », « Clair », « Sombre » avec l'option active sélectionnée. Au retour d'une valeur, appeler `controller?.setThemeMode(mode)` ; le thème change immédiatement et la feuille se ferme.
- Mettre à jour les tests existants de `ParametresScreen` pour fournir un `ThemeScope` (contrôleur avec stockage en mémoire/`SharedPreferences.setMockInitialValues`), et ajouter les cas : affichage de la tuile, ouverture du sélecteur, sélection d'un mode, persistance, absence de régression des autres tuiles.

### 5. Audit et migration des couleurs par zones

Appliquer le remplacement uniquement aux couleurs thématisées ; conserver explicitement les overlays média/vidéo, marques, sémantique et couleurs d'avatars.

- **Coquille et navigation** : `screen_overview.dart` fond `palette.canvas` ; `live_screen.dart` Scaffold/AppBar `palette.canvas` ; vérifier `AppBackNavigator`/`SessionLoadingScreen`.
- **Auth et widgets partagés** : `login_screen.dart` (`RoundIconButton`), `register_screen.dart` (date picker), `production_form_customer.dart` (tokens `MyPalette`), `widget_view.dart` (`CustomRefreshIndicator.backgroundColor: palette.surface`, `CustomeCardWithTextAndIcon` fallback `palette.text`), `app_alert.dart` (garder fonds sémantiques, vérifier texte lisible).
- **Accueil et médias** : `home_screen.dart` (`Color(0xFF8A8A8A)` → `palette.muted`, fallback `Colors.black` → `palette.text` pour les zones non média ; conserver les dégradés/overlays noirs et textes blancs sur images), `hero_carousel.dart` (overlays sur slide conservés ; vérifier fonds hors image), `content_detail_screen.dart`, `video_player_screen.dart` (contrôles blancs/transparents sur lecteur conservés).
- **Contenus, bibliothèque, intervenants, profil, notifications, émissions** : vérifier et corriger les surfaces/textes restants (`intervenant_detail_screen.dart` ombre, `book_detail_screen.dart`, `library_screen.dart`, `contents_screen.dart`, `content_search_screen.dart`, `content_card.dart` overlay badge conservé, `notification_screen.dart`, `edit_profile_screen.dart`, `change_password_screen.dart`, `emissions_screen.dart`).
- **Vérification transverse** : rechercher les `Color(0x...)`, `Colors.white/black/grey`, `AppColors.*` restants dans `lib/feature/**/presentation` et `lib/core/**` et justifier chaque exception (overlay média, marque, sémantique, avatar).

### 6. Tests

- `test/core/theme/theme_controller_test.dart` : défaut système, `load()` pour chaque valeur, valeur inconnue/erreur → système, `setThemeMode` notifie et persiste, restauration au démarrage simulé.
- `test/core/theme/app_theme_test.dart` : `AppTheme.light/dark` ont la bonne `brightness`, `scaffoldBackgroundColor`, `surface`, `onSurface`, `outline`, et les thèmes des composants (bottom sheet, dialog, input, card, list tile, divider, radio) reflètent la palette ; `ThemeScope` notifie ses dépendants.
- `test/feature/auth/parametres_screen_test.dart` : tests existants adaptés au `ThemeScope` + tuile « Thème », sous-titre du mode, ouverture du sélecteur, choix « Sombre »/« Clair »/« Système » applique le mode sans casser Notifications/déconnexion/dark overflow.
- `test/core/theme/theme_scope_test.dart` ou test intégré : un `MaterialApp` piloté par `ThemeController` bascule de `Brightness.light` à `Brightness.dark` sans redémarrage.
- Tests ciblés UI : compléter les tests widget existants des composants partagés/écrans clés pour vérifier en `AppTheme.dark` que les surfaces/textes principaux utilisent `MyPalette.dark` (au minimum `OverviewScreen`/`LiveSreen` pour les fonds shell, `ProductionFormCustomer`/`RoundIconButton`, et un écran de liste) ; exécuter les suites ciblées (`test/core/theme`, `test/feature/auth`, `test/feature/home`, `test/feature/live`, `test/feature/contents`, `test/feature/library`, `test/feature/intervenants`, `test/feature/notification`) et `flutter analyze` sans erreur introduite.

## Risks / Trade-offs

- [Flash du thème système avant chargement de la préférence] → `main()` attend `ThemeController.load()` avant `runApp` ; `MyApp` garde un repli pour instanciation directe.
- [Régression visuelle en thème clair en remplaçant des couleurs fixes] → conserver les valeurs claires existantes dans `MyPalette.light`/tokens ; ne migrer que les couleurs thématisées et préserver explicitement les overlays média/marques.
- [Écrans testés seuls sans `ThemeScope`] → `ThemeScope.maybeOf` et fallback côté `_ThemeTile`; mise à jour des wrappers de tests du sélecteur.
- [Oubli d'un écran ou d'un widget custom] → inventaire grep des couleurs fixes + revue par matrice de zones + tests ciblés clair/sombre ; justifier chaque exception.
- [Deux palettes divergentes] → migration des usages `AppColors`/`AppPalette` vers `MyPalette` et interdiction de nouvelles références legacy.
- [Taille du changement] → découper les tasks par couche (fondation, sélecteur, composants partagés, écrans) et vérifier chaque lot par ses tests avant le suivant.

## Migration Plan

Aucune migration de données. Ajout de la clé `SharedPreferences` `appThemeMode` (absente = mode Système). Déploiement progressif : fondation thème + sélecteur, puis migration des zones UI, puis tests/analyse. Rollback : retirer `ThemeController`/`ThemeScope`, remettre le `themeMode: ThemeMode.system` et les thèmes actuels dans `MyApp`, retirer la tuile « Thème » ; la préférence stockée restante est ignorée sans impact.

## Open Questions

- Aucune question bloquante : le comportement (Système par défaut + choix manuel persisté) et la palette sombre existante sont actés.
