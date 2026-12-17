## Why

L'écran Paramètres (`parametres_screen.dart`) expose des lignes dont les actions sont vides (`onTap: () {}`) : « Site web », « Nous contacter » et « Se déconnecter ». L'utilisateur demande que ces lignes aient un comportement concret : ouvrir le site web, lancer un appel téléphonique et se déconnecter vers l'écran de connexion. Parallèlement, l'API Profile déclarée dans `@api/lpdv-mobile.openapi.json` (`GET /profile`, `PATCH /profile`) doit être couverte par une spécification de capacité car aucune spécification actuelle ne décrit le comportement client de ces endpoints.

## What Changes

- Redessiner `lib/feature/auth/presentation/page/parametres_screen.dart` sur la maquette `openspec-test-mobile/captures/11_parametres.png` : en-tête Profil (avatar, nom, email, bouton modifier), liste de tuiles (Notifications, Changer le mot de passe, Nous contacter, Site web, Se déconnecter).
- La ligne « Site web » ouvre `https://www.laparoledevie.tv/home` dans une WebView intégrée à l'application.
- La ligne « Nous contacter » lance l'appel téléphonique vers le numéro de contact.
- La ligne « Se déconnecter » appelle `POST /auth/logout` via `LogoutBloc`, supprime les tokens stockés et navigue vers `lib/feature/auth/presentation/page/login_screen.dart` avec `pushAndRemoveUntil`.
- L'en-tête Profil affiche les données du backend (`GET /profile` via `ProfileSettingsBloc`) : nom, email, avatar avec repli, et non des valeurs codées en dur.
- Ajouter un écran d'édition du profil (`edit_profile_screen.dart`) pour modifier les champs via `PATCH /profile`, puis recharger l'en-tête.
- Gérer le changement de mot de passe (`change_password_screen.dart`) avec les champs `Formz` dans `ProfileSettingsBloc` et `POST /profile/change-password` : erreurs dérivées de l'état, bouton désactivé tant que le formulaire n'est pas valide.
- Créer une nouvelle capacité spec `profile-api` couvrant `GET /profile`, `PATCH /profile`, `POST /profile/change-password` et `POST /auth/logout` depuis le client mobile (authentification Bearer, gestion des erreurs, mapping des réponses).

## Capabilities

### New Capabilities

- `profile-api`: Comportement client mobile des endpoints Profile `GET /profile`, `PATCH /profile` et `POST /profile/change-password`, ainsi que la déconnexion `POST /auth/logout` (récupération/mise à jour du profil, changement de mot de passe, suppression des tokens et navigation vers login, authentification Bearer, gestion d'erreurs 401/429).

### Modified Capabilities

- (aucune — ce changement ajoute des actions UI et une nouvelle capacité spec, sans modifier les exigences de `profile-social`)

## Impact

- `lib/feature/auth/presentation/page/parametres_screen.dart` : redesign UI, en-tête dynamique alimenté par `GET /profile`, actions Site web / Nous contacter / Se déconnecter, navigation vers édition du profil et changement de mot de passe.
- `lib/feature/profile/presentation/page/edit_profile_screen.dart` : édition du profil et envoi `PATCH /profile`.
- `lib/feature/profile/presentation/page/change_password_screen.dart` : formulaire de changement de mot de passe piloté par `ProfileSettingsBloc` et `Formz`.
- `lib/feature/profile/presentation/bloc/profile_settings_bloc.dart` : chargement, sauvegarde du profil et état du formulaire de mot de passe.
- `lib/feature/auth/presentation/bloc/logout_bloc.dart`, `lib/feature/auth/domaine/usecase/authen_logout_usecase.dart`, `lib/feature/auth/data/repository/auth_repository_impl.dart`, `lib/feature/auth/data/remote_service/remote_service_repository_impl.dart` : déconnexion `POST /auth/logout` et suppression des tokens.
- `lib/feature/auth/presentation/page/login_screen.dart` : cible de navigation après déconnexion (existant, aucune modification requise).
- `openspec/specs/profile-api/spec.md` : spécification de capacité créée/mise à jour.
- `pubspec.yaml` : `url_launcher` et `webview_flutter` déjà présents.
