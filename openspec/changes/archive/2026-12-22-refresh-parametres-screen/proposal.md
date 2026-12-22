# Proposal — refresh-parametres-screen

## Why

L'écran `ParametresScreen` (`lib/feature/auth/presentation/page/parametres_screen.dart`) affiche aujourd'hui les réglages du compte dans trois groupes peu différenciés, sans titres de sections, avec une carte de profil et des tuiles visuellement basiques. Une retouche de l'interface permettra de rendre l'écran plus lisible et plus moderne (hiérarchie claire entre profil, préférences, sécurité/support et déconnexion) sans changer les fonctionnalités existantes.

## What Changes

- Moderniser l'en-tête de l'écran (« Mon compte » + sous-titre) et la carte de profil : avatar mis en valeur (bordure/anneau), nom, email, action « Modifier » plus explicite, états chargement/initiales conservés.
- Organiser les actions en sections titrées (« Préférences », « Sécurité & support », « Session ») avec cartes arrondies, séparateurs et espacements cohérents.
- Retravailler les tuiles de réglage : icône dans une pastille colorée, titre + sous-titre optionnel, chevron, zones tactiles plus généreuses ; la tuile « Se déconnecter » est mise en évidence comme action destructive (fond/icône/texte rouges).
- Conserver à l'identique tous les comportements et libellés existants : ouverture de `NotificationScreen`, `ChangePasswordScreen`, `EditProfileScreen`, appel du support, ouverture du site dans `_WebsiteScreen`, déconnexion via `LogoutBloc`, affichage du profil depuis `ProfileSettingsBloc` et thèmes clair/sombre.
- Ajouter des tests widget ciblés sur la nouvelle présentation et s'assurer que les tests existants (`notification_screen_test`, `logout_session_test`, etc.) restent verts.

## Capabilities

### New Capabilities

- `profile-settings-ui`: Présentation et ergonomie de l'écran Paramètres/Compte (en-tête, carte de profil, sections de réglages, tuiles d'action, état destructif de la déconnexion) tout en conservant les actions existantes.

### Modified Capabilities

- None.

## Impact

- Client mobile Flutter : uniquement `lib/feature/auth/presentation/page/parametres_screen.dart` (widgets privés `_ParametresView`, `_ProfileHeader`, `_SettingsGroup`, `_SettingsTile`, éventuellement `_WebsiteScreen`/`AppBackNavigator` pour cohérence visuelle) et nouveaux tests widget dans `test/feature/auth/`.
- Aucun changement d'API, de logique métier, de navigation fonctionnelle ni de dépendance.
- Aucun changement serveur.
