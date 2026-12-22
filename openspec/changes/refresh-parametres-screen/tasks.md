# Tasks — refresh-parametres-screen

## 1. En-tête et carte de profil

- [ ] 1.1 Retravailler l'en-tête de `_ParametresView` (titre « Mon compte » + sous-titre) et la carte `_ProfileHeader` (avatar `76.r` avec anneau orange, carte arrondie avec ombre douce, nom/email, bouton explicite « Modifier » avec tooltip/semantics) sans modifier le comportement de rechargement/édition du `ProfileSettingsBloc`, puis vérifier avec `flutter analyze`
- [ ] 1.2 Conserver les états chargement/initiales/erreur d'avatar et vérifier le rendu en thèmes clair et sombre

## 2. Sections et tuiles de réglages

- [ ] 2.1 Introduire `_SettingsSection` avec titres « Préférences », « Sécurité & support » et « Session », et remanier `_SettingsGroup` (carte arrondie, bordure, ombre légère, séparateurs entre tuiles) en regroupant Notifications ; Changer le mot de passe, Nous contacter, Site web ; Se déconnecter
- [ ] 2.2 Retravailler `_SettingsTile` (pastille icône arrondie colorée, titre + sous-titre optionnel, chevron, zone tactile confortable) et mettre en évidence la tuile « Se déconnecter » en rouge (fond/icône/texte/chevron) tout en conservant les libellés exacts et les callbacks existants, puis vérifier avec `flutter analyze`
- [ ] 2.3 Vérifier qu'aucun comportement n'a changé : ouverture de `NotificationScreen`, `ChangePasswordScreen`, `EditProfileScreen`, appel support, `_WebsiteScreen` et déconnexion via `LogoutBloc`

## 3. Tests et vérifications

- [ ] 3.1 Ajouter `test/feature/auth/parametres_screen_test.dart` (mocks `ProfileSettingsBloc`/`LogoutBloc` via `getIt`) vérifiant le titre « Mon compte », les titres de sections, les 5 tuiles, le bouton « Modifier », le style rouge de « Se déconnecter » et l'absence de débordement sur écran 360×690 en thème clair et sombre, puis exécuter avec `flutter test test/feature/auth/parametres_screen_test.dart`
- [ ] 3.2 Exécuter `flutter test test/feature/auth/logout_session_test.dart` et vérifier que la navigation vers `NotificationScreen` depuis `ParametresScreen` reste fonctionnelle (test widget ciblé), sans changer les libellés existants
- [ ] 3.3 Exécuter `flutter analyze` sur l'ensemble du projet et corriger toute erreur introduite

## Workflow follow-up

- Archiver le changement après validation des exigences de revue du projet.
- Vérifier le résultat archivé.
