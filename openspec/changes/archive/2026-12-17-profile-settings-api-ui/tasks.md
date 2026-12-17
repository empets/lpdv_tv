## 1. Redesign UI - écran Paramètres

- [x] 1.1 Redessiner `parametres_screen.dart` sur la maquette `openspec-test-mobile/captures/11_parametres.png` (en-tête Profil avec avatar/nom/email/bouton modifier, groupe de tuiles) et vérifier la compilation (`flutter analyze` sans erreur liée à l'écran)
- [x] 1.2 Implémenter l'action « Site web » : ouvrir `https://www.laparoledevie.tv/home` dans une WebView intégrée (l'utilisateur reste dans l'application) et vérifier l'affichage du site
- [x] 1.3 Implémenter l'action « Nous contacter » : lancer l'appel téléphonique via `url_launcher.launchUrl` avec schéma `tel:` (numéro à confirmer, voir Open Question) et vérifier que l'appel se lance
- [x] 1.4 Implémenter l'action « Se déconnecter » : naviguer vers `login_screen.dart` et vérifier que l'écran de connexion s'affiche
- [x] 1.5 Gérer les exceptions `url_launcher` (appareil ne supportant pas `tel:`/`https:`) avec une alerte `AppAlert` et vérifier l'affichage de l'alerte en cas d'échec
- [x] 1.6 Alimenter l'en-tête Profil (nom, email, avatar) via `ProfileSettingsBloc` et `GET /profile` au lieu des valeurs codées en dur, avec avatar de repli
- [x] 1.7 Implémenter l'écran d'édition du profil (`edit_profile_screen.dart`) prérempli depuis `GET /profile` et enregistrant les champs modifiés via `PATCH /profile`, puis recharger l'en-tête après succès
- [x] 1.8 Implémenter « Changer le mot de passe » (`change_password_screen.dart`) avec les champs `Formz` dans `ProfileSettingsBloc`, erreurs dérivées de l'état et bouton désactivé tant que le formulaire n'est pas valide, puis `POST /profile/change-password`

## 2. Spécification capacité profile-api

- [x] 2.1 Créer `openspec/specs/profile-api/spec.md` avec les exigences `GET /profile` et `PATCH /profile` (scénarios succès, 401, erreur réseau) et vérifier la présence du fichier
- [x] 2.2 Vérifier que `openspec validate --change "profile-settings-api-ui"` passe (au moins une capacité déclarée, delta valide)

## 3. Vérification finale

- [x] 3.1 Exécuter `flutter analyze` sur l'écran Paramètres et vérifier l'absence d'erreurs liées au changement
- [x] 3.2 Vérifier manuellement que les trois tuiles (Site web, Nous contacter, Se déconnecter) ont le comportement attendu au clic
- [x] 3.3 Brancher « Se déconnecter » sur `LogoutBloc` : appel `POST /auth/logout`, suppression des tokens et navigation `pushAndRemoveUntil` vers `LoginScreen`, avec alerte en cas d'échec
- [x] 3.4 Vérifier `flutter analyze` sur `parametres_screen.dart`, `edit_profile_screen.dart`, `change_password_screen.dart` et `profile_settings_bloc.dart` sans erreur
