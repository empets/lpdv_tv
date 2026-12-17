## Context

L'écran Paramètres (`lib/feature/auth/presentation/page/parametres_screen.dart`) existe déjà avec un groupe de tuiles (_SettingsTile) et une carte d'entête (_ProfileHeader). Les tuiles « Site web », « Nous contacter » et « Se déconnecter » avaient `onTap: () {}` et l'en-tête affichait des valeurs fictives. Le projet dépend déjà de `url_launcher: ^6.2.6`, `webview_flutter: ^4.4.2`, `flutter_bloc`, `formz` et `injectable` (voir pubspec.yaml). `go_router: ^17.0.0` est présent pour la navigation. L'écran de connexion `login_screen.dart` et le bloc `AuthenLoginBloc` existent déjà et servent de modèle pour le formulaire `Formz`.

Le changement précédent `parametres-contact-lien` a déjà couvert « Nous contacter → email » et « Site web → WebView intégrée ». Ce nouveau changement modifie ce comportement : « Nous contacter » lance un appel téléphonique et « Site web » ouvre `https://www.laparoledevie.tv/home` directement. Se déconnecter navigue vers l'écran de connexion.

## Goals / Non-Goals

**Goals:**
- Redessiner `parametres_screen.dart` sur la maquette `openspec-test-mobile/captures/11_parametres.png`.
- La ligne « Site web » ouvre `https://www.laparoledevie.tv/home` dans une WebView intégrée à l'application.
- La ligne « Nous contacter » lance l'appel téléphonique via `url_launcher` (`tel:`).
- La ligne « Se déconnecter » appelle `POST /auth/logout` via `LogoutBloc`, supprime les tokens stockés et navigue vers `login_screen.dart` avec `pushAndRemoveUntil`.
- Alimenter l'en-tête Profil avec `ProfileSettingsBloc` et `GET /profile` : nom, email, avatar (`avatarUrl`) avec image de repli en cas d'absence ou d'erreur.
- Implémenter l'écran d'édition du profil (`edit_profile_screen.dart`) : chargement du profil, édition des champs, envoi `PATCH /profile` des champs modifiés, retour à Paramètres et rechargement de l'en-tête.
- Implémenter le changement de mot de passe (`change_password_screen.dart`) sur le modèle de `login_screen.dart` : champs `Formz` dans `ProfileSettingsBloc` (`TextFormz` pour actuel et confirmation, `PasswordTextFormz` pour le nouveau), erreurs dérivées de l'état, confirmation comparée au nouveau mot de passe, bouton désactivé tant que `isPasswordFormValid` est faux, appel `POST /profile/change-password` à la soumission.
- Conserver le style visuel existant (tuiles _SettingsTile, palette MyPalette, icônes assets.images.navigator).
- Spécifier le comportement client des endpoints Profile `GET /profile`, `PATCH /profile`, `POST /profile/change-password` et `POST /auth/logout` (capacité `profile-api`).

**Non-Goals:**
- Modifier l'écran `login_screen.dart` (cible de navigation uniquement, pas de changement d'implémentation requis).
- Implémenter le serveur des endpoints Profile (déclarés dans le contrat OpenAPI, hors périmètre mobile).
- Changer le comportement des autres tuiles existantes (Notifications, Changer le mot de passe).

## Decisions

- **Déconnexion** : fournir `LogoutBloc` dans `ParametresScreen` ; le clic sur « Se déconnecter » envoie `LogoutRequested`. Le BLoC appelle `AuthenLogoutUsecase` → `AuthRepository.logout()` → `POST /auth/logout`. En succès, `AuthRepositoryImpl` supprime les tokens via `AuthTokenStorage.clear()`, puis l'écran navigue vers `LoginScreen` avec `Navigator.pushAndRemoveUntil` pour vider la pile. En erreur, afficher le message backend via `AppAlert` et conserver la session.
- **Ouverture site web** : ouvrir un écran intégré avec `webview_flutter` (`WebViewController` chargeant `https://www.laparoledevie.tv/home`), afin que l'utilisateur reste dans l'application. Alternative `url_launcher` rejetée car elle quitte l'application vers le navigateur.
- **Appel téléphonique** : `url_launcher.launchUrl(Uri(scheme: 'tel', path: '<numéro>'))`. Le numéro de contact est à confirmer (non fourni dans la requête) ; à défaut, utiliser le numéro affiché sur le site ou un numéro par défaut défini au design.
- **En-tête dynamique** : `ParametresScreen` fournit `ProfileSettingsBloc` et déclenche `ProfileSettingsLoadRequested`. `_ProfileHeader` utilise un `BlocBuilder` pour lire `state.profile` et afficher `name`, `email` et `avatarUrl`, avec avatar de repli (`assets.images.image`) si l'URL est absente ou échoue.
- **Édition du profil** : `EditProfileScreen` charge le profil via `ProfileSettingsBloc` puis envoie `ProfileSettingsSaveRequested` avec un `UpdateProfileRequest` partiel (`PATCH /profile`). Un retour `true` déclenche le rechargement de l'en-tête.
- **Changement de mot de passe** : suivre le modèle de `login_screen.dart`. Les events `ProfileSettingsCurrentPasswordChanged`, `ProfileSettingsNewPasswordChanged`, `ProfileSettingsConfirmPasswordChanged` mettent à jour les `FormzInput` et `isPasswordFormValid` ; `ProfileSettingsPasswordSubmitted` valide puis appelle `POST /profile/change-password`. L'écran lit l'état via `BlocBuilder`/`BlocListener` et ne fait aucune validation locale.
- **Style UI** : réutiliser le composant `_SettingsTile` existant pour les tuiles modifiées, en conservant l'icône, le titre, la flèche chevron et le fond de groupe.

## Risks / Trade-offs

- [url_launcher peut lever une exception si l'appareil ne supporte pas `tel:` ou `https:`] → Attraper l'exception et afficher une alerte via `AppAlert` (modèle déjà utilisé dans `login_screen.dart`).
- [Le redésign modifie l'écran existant] → Risque de régression visuelle sur les tuiles inchangées ; atténué par la réutilisation de `_SettingsTile` et `_ProfileHeader` existants.
- [Échec de `POST /auth/logout`] → L'utilisateur reste connecté et voit le message d'erreur ; pas de suppression des tokens en cas d'échec.
- [Échec de `PATCH /profile`] → L'écran d'édition reste ouvert avec le message d'erreur backend ; l'en-tête n'est rechargé qu'après succès.
- [Profil sans avatar ou URL invalide] → Repli sur l'image asset locale.

## Open Questions

- Aucune : le numéro de contact (`+2250709184609`, appel `tel:`) et la navigation de déconnexion (`pushAndRemoveUntil` vers `LoginScreen`) sont implémentés.
