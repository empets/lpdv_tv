## 1. Dépendances

- [x] 1.1 Ajouter webview_flutter à pubspec.yaml et vérifier que `flutter pub get` réussit (vérification : dépendance présente et pub get sans erreur)

## 2. UI - Paramètres

- [x] 2.1 Remplacer l'action _showSoon de « Nous contacter » par l'ouverture de l'email info@laparoledevie.tv via url_launcher (vérification : clic ouvre l'app email avec l'adresse pré-remplie)
- [x] 2.2 Ajouter une ligne « Site web » ouvrant www.laparoledevie.tv dans une WebView intégrée, même style que les autres lignes (vérification : clic affiche le site dans l'app sans la quitter)

## 3. Vérification

- [x] 3.1 L'application compile (`flutter analyze` sans erreur liée au changement) et l'écran Paramètres affiche les deux nouvelles actions
