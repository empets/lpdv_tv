## 1. Configuration asset

- [x] 1.1 Déclarer `assets/images/image.png` dans la section `assets` de `pubspec.yaml` et vérifier que le fichier est présent à la racine du projet.

## 2. Implémentation de l'avatar

- [x] 2.1 Modifier `_ProfileAvatar` dans `parametres_screen.dart` pour afficher `assets/images/image.png` quand `profile.avatarUrl` est vide, en conservant l'image distante quand l'URL est renseignée. Vérifier que l'asset s'affiche sans URL d'avatar et que l'URL prévaut quand définie.

## 3. Nav bar

- [x] 3.1 Ajouter la nav bar (AppBar) de l'écran de paramètres avec le titre "Profil", un bouton d'options rond à droite et des actions cohérentes avec le style Material de l'app.

## 4. Vérification

- [x] 4.1 Lancer `flutter analyze` sur le fichier modifié et confirmer l'absence d'erreurs liées aux changements.

## 5. Vue "Profil" de la maquette

- [x] 5.1 Remplacer la carte d'en-tête par une carte de résumé : avatar 56, nom, email et icône d'édition ouvrant le mode modification.
- [x] 5.2 Remplacer la liste des champs et les deux boutons par deux groupes de réglages ("Carnet d'adresses", "Historique des commandes", "Langue", "Notifications" / "Changer le mot de passe", "Nous contacter", "Aide", "Politique de confidentialité", "Conditions générales", "Se déconnecter"), avec message "Bientôt disponible." pour les entrées sans écran cible.
- [x] 5.3 Adapter le fond de l'écran (`0xFFF4F5F7` en clair), les cartes blanches arrondies et le thème sombre, puis relancer `flutter analyze`.
