# Proposal — app-dark-mode

## Why

L'application possède déjà une palette sombre (`MyPalette.dark`) et un `darkTheme` dans `MyApp`, mais le mode sombre n'est pas complet : le thème suit uniquement le système sans choix utilisateur, les thèmes Material ne couvrent pas tous les composants, et plusieurs écrans ou widgets utilisent encore des couleurs fixes claires (fonds `0xFFF4F5F7`, `Colors.white`, `AppColors.background/ink`, textes noirs par défaut). Résultat : en thème sombre, certaines surfaces, AppBars, formulaires ou textes restent clairs ou peu lisibles.

L'objectif est de livrer un dark mode fiable sur toute l'application, avec un choix manuel Système / Clair / Sombre dans Compte, persisté entre les lancements, et une adaptation complète de tous les écrans et composants au thème actif.

## What Changes

- **Choix et persistance du thème** : ajouter un contrôle de thème (Système par défaut, Clair, Sombre) dans la section « Préférences » de l'écran Compte, avec persistance locale via `SharedPreferences` et restauration au démarrage.
- **Application globale du thème** : piloter `MaterialApp.themeMode` depuis ce contrôle, avec mise à jour immédiate de toute l'application (écrans, routes, dialogues, bottom sheets, clavier/formulaires, barre de navigation et barre d'état).
- **Thèmes Material complets** : extraire/construire des thèmes clair et sombre cohérents (`colorScheme`, `scaffoldBackgroundColor`, AppBar, BottomNavigationBar, BottomSheet, Dialog, Card, InputDecoration, ListTile, Divider, Switch/Radio, SnackBar) à partir de la palette de marque.
- **Audit et migration des couleurs dans toute l'UI** : remplacer les surfaces/textes/bordures fixes par les tokens de la palette active dans les écrans et widgets partagés (Accueil, En direct, Compte, Auth/inscription, Contenus/Recherche, Détails contenu/livre/intervenant, Bibliothèque, Notifications, Profil, Émissions, Lecteur, alertes, formulaires et widgets custom), tout en conservant les couleurs intentionnelles (overlays sur images/vidéos, marques orange/bleu, états sémantiques rouge/vert/jaune, couleurs d'avatars de chat).
- **Unification de la palette** : étendre `MyPalette` avec les tokens manquants (`surfaceAlt`, ombre, etc.) et migrer les usages restants de `AppColors`/`AppPalette` vers `MyPalette` pour éviter deux systèmes de thème divergents.
- **Tests** : tests unitaires du contrôleur/stockage du thème, tests widget du sélecteur dans Compte, tests des thèmes clair/sombre et vérifications ciblées d'écrans en thème sombre.

## Capabilities

### New Capabilities

- `theme-preference`: mode de thème par défaut (système), choix manuel Système/Clair/Sombre depuis Compte, persistance/restauration et application immédiate à toute l'application.
- `dark-mode-ui`: adaptation visuelle de tous les écrans, composants Material et widgets partagés au thème actif (clair/sombre), avec lisibilité, contraste et conservation des couleurs intentionnelles.

### Modified Capabilities

- `profile-settings-ui`: la section « Préférences » de l'écran Compte inclut désormais l'action « Thème » ouvrant le sélecteur Système/Clair/Sombre, en plus de « Notifications ».

## Impact

- `lib/my_app.dart` (contrôle du `themeMode`, thèmes et `ThemeScope`).
- Nouveaux fichiers sous `lib/core/theme/` : contrôleur de thème, stockage `SharedPreferences`, scope et définitions `ThemeData`.
- `lib/core/app_color/app_color.dart` (extension de `MyPalette`), `lib/core/cutome_widgets/widget_view.dart`, `lib/core/cutome_widgets/production_form_customer.dart`, `lib/core/constat/app_colors.dart` (usages migrés).
- Écrans et widgets de présentation dans `lib/feature/**` et `lib/screen_overview.dart` (remplacement des couleurs fixes par la palette, thèmes d'écran).
- `lib/feature/auth/presentation/page/parametres_screen.dart` (tuile « Thème » + sélecteur).
- Tests existants à adapter (wrapper `ThemeScope` pour `ParametresScreen`) et nouveaux tests sous `test/core/theme/`, `test/feature/auth/` et éventuellement tests ciblés d'écrans.
- Aucun changement d'API, de backend, de contrat de données ou de dépendance externe ; utilisation de `shared_preferences` déjà présent.
