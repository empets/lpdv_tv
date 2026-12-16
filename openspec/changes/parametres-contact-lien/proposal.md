## Pourquoi

Dans l'écran Paramètres (`parametres_screen.dart`), la ligne « Nous contacter » affiche simplement un message « Bientôt disponible ». Les utilisateurs n'ont aucun moyen d'envoyer un email à `info@laparoledevie.tv` ni d'ouvrir le site `www.laparoledevie.tv` depuis l'application. Ce changement ajoute ces deux actions, dans le même style visuel que les autres lignes de paramètres.

## Quels changements

- La ligne « Nous contacter » ouvre l'application email par défaut avec l'adresse `info@laparoledevie.tv` pré-remplie.
- Une nouvelle ligne « Site web » ouvre le lien `www.laparoledevie.tv` dans une WebView intégrée, l'utilisateur restant dans l'application.
- Les deux lignes conservent le style des autres lignes de paramètres (icône, titre, flèche chevron, fond de groupe).

## Capacités

### Nouvelles capacités

- `profile-contact`: actions de contact depuis l'écran Paramètres (email et site web).

### Capacités modifiées

- (aucune)

## Impact

- `lib/feature/auth/presentation/page/parametres_screen.dart` : ajout de la ligne « Site web » et remplacement de l'action « Nous contacter » par l'ouverture de l'email.
- Dépendance `url_launcher` (ou équivalent déjà présent) pour l'email et le lien web ; `webview_flutter` (ou équivalent) pour la WebView intégrée. À confirmer dans `pubspec.yaml` et le design.
