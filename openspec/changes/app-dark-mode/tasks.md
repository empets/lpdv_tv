# Tasks — app-dark-mode

## 1. Fondation du contrôleur de thème

- [x] 1.1 Créer `lib/core/theme/app_theme_storage.dart` (`AppThemeStorage`, clé `appThemeMode`, valeurs `system`/`light`/`dark`, lecture/écriture tolérantes aux erreurs, `SharedPreferences` injectable) et `lib/core/theme/theme_controller.dart` (`ThemeController extends ChangeNotifier` : `themeMode` défaut `system`, `load()`, `setThemeMode()` avec notification immédiate et persistance) ; vérifier avec `flutter test test/core/theme/theme_controller_test.dart` (défaut système, chargement des 3 modes, valeur invalide → système, persistance, notification)
- [x] 1.2 Créer `lib/core/theme/theme_scope.dart` (`ThemeScope extends InheritedNotifier<ThemeController>`, `maybeOf`) et vérifier avec un test widget qu'un `MaterialApp` piloté par `ThemeController` + `ThemeScope` bascule `Brightness.light` ↔ `Brightness.dark` sans redémarrage et que les dépendants se reconstruisent après `setThemeMode`
- [x] 1.3 Créer `lib/core/theme/app_theme.dart` (`AppTheme.light`/`AppTheme.dark` : `ColorScheme.fromSeed` avec la bonne `brightness`, `scaffoldBackgroundColor`/`surface`/`onSurface`/`outline` issus de `MyPalette`, thèmes AppBar, BottomNavigationBar, BottomSheet, Dialog, InputDecoration, Card, ListTile, Divider, Switch, Radio, SnackBar, `SystemUiOverlayStyle` selon la luminosité) ; vérifier avec `flutter test test/core/theme/app_theme_test.dart` (thèmes clair/sombre, couleurs de composants, `systemOverlayStyle`)
- [x] 1.4 Modifier `lib/my_app.dart` et `lib/main.dart` : créer/charger `ThemeController` avant `runApp` dans `main`, accepter un contrôleur optionnel dans `MyApp`, envelopper `MaterialApp` dans `ThemeScope` + `ListenableBuilder` pour fournir `theme`, `darkTheme` et `themeMode: controller.themeMode`, libérer le contrôleur possédé ; vérifier avec `flutter analyze` et le test de bascule de thème

## 2. Palette unifiée et composants partagés

- [x] 2.1 Étendre `MyPalette` dans `lib/core/app_color/app_color.dart` avec `brightness`/`isDark`, `surfaceAlt`, `shadow` et `divider` (valeurs claires cohérentes avec l'existant, valeurs sombres dérivées de `MyColors`), puis vérifier avec `flutter test test/core/app_color/my_palette_test.dart` (résolution selon `Brightness.dark`/`light`, contraste texte/surface non nul, tokens présents)
- [x] 2.2 Migrer `lib/core/cutome_widgets/production_form_customer.dart` de `AppColors.of(context)` vers `MyPalette.of(context)` (`text`, `muted`, `border`, `surfaceAlt`, erreur via `MyColors.primaryRed`) et `lib/feature/auth/presentation/page/login_screen.dart` (`RoundIconButton` : `palette.surface`, `palette.border`, `palette.text`) ; vérifier avec `flutter test test/core/cutome_widgets/production_form_customer_test.dart` (couleurs de champ et de texte en clair et sombre)
- [x] 2.3 Remplacer `ColorScheme.light` du sélecteur de date dans `lib/feature/auth/presentation/page/register_screen.dart` par un `ColorScheme` de même `brightness` que le thème actif ; vérifier avec `flutter test test/feature/auth` et un test widget ciblé du sélecteur de date en thème sombre
- [x] 2.4 Corriger `lib/core/cutome_widgets/widget_view.dart` : fond de `CustomRefreshIndicator` via `MyPalette.of(context).surface` et fallback texte de `CustomeCardWithTextAndIcon` via `MyPalette.of(context).text` ; vérifier avec `flutter test test/core/cutome_widgets/widget_view_dark_test.dart` en thèmes clair et sombre
- [x] 2.5 Auditer `lib/core/alerte/app_alert.dart`, `lib/core/connexion/offline_screen.dart`, `lib/core/session/session_loading_screen.dart`, `lib/feature/splash/presentation/page/splash_screen.dart`, `lib/feature/app_version/presentation/page/app_version_blocking_screen.dart` et `lib/feature/feature_update/presentation/page/feature_update_*.dart` pour supprimer les surfaces/textes clairs fixes tout en gardant les fonds sémantiques/marque ; vérifier avec les tests existants (`flutter test test/core test/feature/app_version test/feature/feature_update`)

## 3. Sélecteur de thème dans Compte

- [x] 3.1 Ajouter la tuile « Thème » dans la section « Préférences » de `lib/feature/auth/presentation/page/parametres_screen.dart` (sous-titre = mode courant Système/Clair/Sombre, icône Material dédiée via extension de `_SettingsTile`) et le `showModalBottomSheet` avec `RadioListTile` « Système », « Clair », « Sombre » utilisant la palette active ; au choix appeler `ThemeScope.maybeOf(context)?.setThemeMode(mode)` ; vérifier avec `flutter test test/feature/auth/parametres_screen_test.dart` (tuile visible, sous-titre, ouverture, sélection, fermeture)
- [x] 3.2 Adapter les tests existants de `ParametresScreen` pour fournir un `ThemeScope` (contrôleur avec `SharedPreferences.setMockInitialValues`) et ajouter les cas de persistance/restauration du mode choisi ; vérifier que la feuille modale et l'écran restent lisibles en `AppTheme.dark` sans débordement
- [x] 3.3 Vérifier l'absence de régression des actions existantes de Compte et de la navigation : `flutter test test/feature/auth/parametres_screen_test.dart test/feature/auth/logout_session_test.dart` et cas Notifications ciblé de `test/feature/notification/notification_screen_test.dart`

## 4. Coquille principale et onglet En direct

- [x] 4.1 Remplacer les fonds fixes de `lib/screen_overview.dart` (`Color(0xFFF4F5F7)`) et `lib/feature/live/live_screen.dart` (Scaffold/AppBar `0xFFF4F5F7`) par `MyPalette.of(context).canvas`, et vérifier que la barre de navigation inférieure et les surfaces En direct suivent le thème ; vérifier avec un test widget ciblé en `AppTheme.dark` (fond du Scaffold = `MyPalette.dark.canvas`, AppBar/nav = palette sombre) et `flutter test test/screen_overview_refresh_test.dart test/feature/live`
- [x] 4.2 Auditer `lib/feature/live/presentation/widget/live_chat_panel.dart` et `live_stream_widgets.dart` : utiliser la palette pour bulles/titres/états, conserver les couleurs d'avatars et badges sur média ; vérifier avec `flutter test test/feature/live` et un test widget ciblé en thème sombre

## 5. Accueil, médias et lecteur

- [x] 5.1 Corriger les couleurs thématisées de `lib/feature/home/presentation/page/home_screen.dart` (`Color(0xFF8A8A8A)` → `palette.muted`, fallback texte noir → `palette.text` hors overlay) et vérifier `hero_carousel.dart` (overlays sur slide conservés) ; vérifier avec un test widget Accueil en `AppTheme.dark` et `flutter test test/feature/home`
- [x] 5.2 Auditer `content_detail_screen.dart`, `video_player_screen.dart` et `emissions_screen.dart` : surfaces/textes hors média via `MyPalette`, contrôles du lecteur et dégradés média conservés ; vérifier avec `flutter test test/feature/home test/feature/favorites` et un test ciblé en thème sombre

## 6. Catalogue, bibliothèque, intervenants, notifications et profil

- [x] 6.1 Auditer et corriger `contents_screen.dart`, `content_search_screen.dart`, `emissions_screen.dart`, `library_screen.dart`, `book_detail_screen.dart`, `notification_screen.dart`, widgets `content_card.dart`/`book_card.dart`/`contents_entry_bar.dart` : surfaces/textes via `MyPalette`, overlays de vignettes conservés ; vérifier avec `flutter test test/feature/contents test/feature/library test/feature/notification` et un test ciblé de carte en thème sombre
- [x] 6.2 Auditer et corriger `intervenants_section.dart`, `intervenant_card.dart`, `intervenant_detail_screen.dart`, `edit_profile_screen.dart`, `change_password_screen.dart`, `parametres_screen.dart` (ombres noires → `palette.shadow`, surfaces/textes via palette) ; vérifier avec `flutter test test/feature/intervenants test/feature/profile test/feature/auth` et un test ciblé en thème sombre

## 7. Vérification transverse et analyse

- [x] 7.1 Passer en revue les occurrences restantes de `Color(0x...)`, `Colors.white`, `Colors.black`, `AppColors.*` dans `lib/feature/**/presentation`, `lib/core/**` et `lib/screen_overview.dart` ; remplacer celles qui sont thématisées et lister les exceptions intentionnelles (overlays média/vidéo, marques, sémantique, avatars) dans le résumé de vérification
- [x] 7.2 Vérifier le scénario complet : bascule Système → Clair → Sombre depuis Compte, navigation Accueil/En direct/Compte + ouverture d'un dialogue/feuille modale, persistance après recréation du contrôleur ; couvrir par les tests du contrôleur/sélecteur et un test widget d'intégration de bascule
- [x] 7.3 Exécuter `flutter analyze` sur l'ensemble du projet et corriger toute erreur introduite (0 erreur attendue)

## Workflow follow-up

- Archiver le changement après validation des exigences de revue du projet.
- Vérifier le résultat archivé.
