## Context

L'écran Paramètres (`parametres_screen.dart`) existe déjà avec un groupe de lignes de paramètres (_SettingsRow). La ligne « Nous contacter » appelle actuellement `_showSoon`. Le projet dépend déjà de `url_launcher: ^6.2.6` (voir pubspec.yaml). Aucune dépendance WebView n'est présente actuellement.

## Goals / Non-Goals

**Goals:**
- Ouvrir l'application email par défaut avec `info@laparoledevie.tv` pré-remplie quand l'utilisateur clique sur « Nous contacter ».
- Ouvrir `www.laparoledevie.tv` dans une WebView intégrée quand l'utilisateur clique sur « Site web », l'utilisateur restant dans l'application.
- Conserver le style visuel des autres lignes de paramètres (icône, titre, flèche chevron, fond de groupe).

**Non-Goals:**
- Composer un corps d'email pré-rempli (sujet/corps optionnels, à décider plus tard).
- Ouvrir le site web dans un navigateur externe (WebView intégrée requise pour rester dans l'application).
- Modifier les autres lignes de paramètres existantes.

## Decisions

- **Email** : utiliser `url_launcher` (`launchUrl` avec `mailto:info@laparoledevie.tv`), déjà présent dans pubspec.yaml, pas de nouvelle dépendance.
- **Site web** : ajouter `webview_flutter` pour une WebView intégrée, car le requirement spécifie que l'utilisateur reste dans l'application. Alternative envisagée : `url_launcher` avec navigateur externe — rejetée car l'utilisateur quitterait l'application.
- **UI** : ajouter une ligne « Site web » à côté de « Nous contacter » dans le même _SettingsGroup, réutilisant le composant _SettingsRow existant pour garder le style cohérent.

## Risks / Trade-offs

- [Ajout de `webview_flutter` augmente la taille de l'application et nécessite une configuration plateforme (iOS/macOS/Android)] → accepter, c'est le coût de rester dans l'application.
- [Le `mailto:` peut ne pas être configuré sur l'appareil de l'utilisateur] → `url_launcher` lève une exception ; attraper et afficher une alerte via AppAlert (modèle déjà utilisé dans l'écran).
