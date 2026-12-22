# Design — refresh-parametres-screen

## Context

Voir `proposal.md` — Why. État actuel de `lib/feature/auth/presentation/page/parametres_screen.dart` :

- `ParametresScreen` fournit `ProfileSettingsBloc` et `LogoutBloc` via `getIt`, puis rend `_ParametresView`.
- `_ParametresView` contient un titre « Profil », `_ProfileHeader` (avatar/initiales, nom, email, bouton crayon), puis un `ListView` avec trois `_SettingsGroup` : Notifications seule, Changer le mot de passe / Nous contacter / Site web, Se déconnecter.
- `_SettingsGroup` est une carte blanche bordée arrondie ; `_SettingsTile` est un `ListTile` icône + titre + chevron.
- `_WebsiteScreen`/`AppBackNavigator` assurent l'ouverture du site ; `ProfileSettingsBloc` alimente nom/email/avatar ; `LogoutBloc` gère la déconnexion et la redirection via `SessionScope`.
- Tests existants dépendants : `test/feature/notification/notification_screen_test.dart` (tape sur « Notifications »), `test/feature/auth/logout_session_test.dart` (tape sur « Se déconnecter » après `ensureVisible`).

## Goals / Non-Goals

**Goals :**
- Retravailler uniquement la présentation de l'écran Paramètres/Compte : header, carte de profil, sections titrées, tuiles plus lisibles, déconnexion mise en évidence.
- Conserver strictement les libellés, callbacks, BLoC, navigation et comportements.
- Rester compatible thèmes clair/sombre, petits écrans et tests existants.

**Non-Goals :**
- Modifier les APIs, BLoC, modèles, logique de profil/déconnexion ou navigation.
- Ajouter de nouvelles fonctionnalités (statistiques, abonnement, etc.).

## Decisions

### 1. En-tête et structure générale
- En-tête : titre « Mon compte » (24 sp, w800) + sous-titre discret « Gérez votre profil et vos préférences » (12 sp, palette.muted), padding `16.w/12.h`.
- Carte de profil `_ProfileHeader` repensée :
  - conteneur `palette.surface`, rayon `24.r`, bordure `palette.border`, ombre douce (`Colors.black.withValues(alpha: 0.06)`, blurRadius 16, offset (0, 6)) ;
  - avatar `76.r` avec anneau orange (`MyColors.primaryOrange.withValues(alpha: 0.35)`, largeur 2), ellipse/arrondi 18.r ; image réseau avec fallback image asset, initiales sinon ;
  - bloc nom (20 sp, w800, ellipsis) + email (13 sp, muted, ellipsis) ;
  - bouton explicite `TextButton.icon` / pilule « Modifier » avec icône `edit_rounded`, tooltip/semantics « Modifier le profil », fond `MyColors.primaryOrange.withValues(alpha: 0.12)`, texte/icône orange, aligné sous les infos ou à droite selon largeur (utiliser un `Wrap`/`Column` pour éviter le débordement) ; garde l'appel `onEdit`.
  - Pendant le chargement (`state.isLoading`, profil null) : nom « Chargement… » + email vide comme actuellement, sans saut de mise en page.

### 2. Sections titrées
Introduire `_SettingsSection({required String title, required List<Widget> children})` :
- titre en majuscules `11.sp`, `w700`, `letterSpacing 0.8`, couleur `palette.muted`, padding gauche `6.w`, marge basse `8.h` ;
- contenu dans `_SettingsGroup` remanié : carte `palette.surface`, rayon `22.r`, bordure `palette.border`, ombre légère, `Clip.antiAlias`, séparateurs entre tuiles (`Divider(height: 1, indent: 72.w, color: palette.border)`).

Sections :
1. « Préférences » → Notifications (sous-titre « Alertes et nouveautés »).
2. « Sécurité & support » → Changer le mot de passe (« Sécurité du compte »), Nous contacter (« +225 07 09 18 46 09 »), Site web (« www.laparoledevie.tv »).
3. « Session » → Se déconnecter (« Fermer votre session »), style destructif.

### 3. Tuiles `_SettingsTile`
- Remplacer le simple `ListTile` par une tuile personnalisée (ou `ListTile` enrichi) :
  - `minVerticalPadding` / hauteur minimale ~64.h, padding horizontal `16.w` ;
  - `leading` : pastille carrée arrondie `42.r` (fond `iconColor` à 12 % d'opacité ou `MyColors.primaryOrange`/bleu selon section, rouge pour déconnexion) contenant l'icône SVG `20-22.w` ;
  - `title` : titre `15-16.sp`, `w600`, couleur `palette.text` ou rouge ; `subtitle` optionnel `11-12.sp`, `palette.muted`, max 1 ligne ;
  - `trailing` : chevron `Icons.chevron_right_rounded`, `palette.muted` (ou rouge pour déconnexion) ;
  - `onTap` conservé ; ripple Material.
- La tuile « Se déconnecter » reçoit un `backgroundColor` rouge très léger (`Colors.red.withValues(alpha: 0.06)`) et des couleurs rouge (icône, titre, chevron) ; le titre reste exactement « Se déconnecter ».

### 4. Conservation des comportements
Aucun changement dans `_ParametresView` pour :
- `_openEditProfile` (push `EditProfileScreen`, rechargement + `AppAlert.showSuccess`),
- `_SettingsTile` Notifications → `NotificationScreen`,
- Changer le mot de passe → `ChangePasswordScreen` + `AppAlert`,
- Nous contacter → `FlutterPhoneDirectCaller.callNumber('+2250709184609')`,
- Site web → `_WebsiteScreen` (WebView),
- `_logout` → `LogoutBloc.add(LogoutRequested())` + `BlocListener`/`SessionScope.onLogoutSuccess` inchangés.
- `_WebsiteScreen`/`AppBackNavigator` : laisser la logique, éventuellement aligner le style de l'AppBar (fond `palette.canvas`) sans changer la navigation.

### 5. Tests
- Nouveau `test/feature/auth/parametres_screen_test.dart` (mocks `ProfileSettingsBloc`/`LogoutBloc` enregistrés via `getIt`, `ScreenUtilInit` + thème clair/sombre) vérifiant : titre « Mon compte », présence des sections « Préférences », « Sécurité & support », « Session », libellés des 5 tuiles, bouton « Modifier », style rouge de la tuile de déconnexion et aucun débordement sur écran 360×690.
- Vérifier que `notification_screen_test.dart` et `logout_session_test.dart` restent verts (libellés conservés).

## Risks / Trade-offs

- [Tests existants dépendants des libellés/positions] → conserver exactement « Notifications » et « Se déconnecter » et leurs `onTap` ; vérifier `ensureVisible` pour la tuile du bas.
- [Débordement sur petits écrans] → structure en `ListView` défilable, `Wrap` pour l'action Modifier, textes `maxLines` + `ellipsis`.
- [Contraste en thème sombre] → utiliser exclusivement `MyPalette.of(context)` et couleurs de marque avec opacités.

## Migration Plan

Aucune migration. Modification localisée à l'écran et ajout de tests ; rollback en restaurant l'ancien layout.

## Open Questions

- Aucune question bloquante : les libellés et actions restent inchangés, seule la présentation évolue.
