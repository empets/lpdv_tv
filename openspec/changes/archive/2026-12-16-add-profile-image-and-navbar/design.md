## Context

L'écran `parametres_screen.dart` affichait une carte d'en-tête (avatar, nom, bio, compteurs d'abonnés), une liste brute de champs du profil et deux boutons pleine largeur. L'asset `assets/images/image.png` n'était pas déclaré dans `pubspec.yaml`. La build n'avait pas d'`appBar`.

La vue est maintenant alignée sur le mockup fourni : un écran "Profil" en liste de réglages, avec une carte de résumé, deux groupes de réglages et un menu d'options. Voir proposal.md pour la motivation.

## Goals / Non-Goals

**Goals:**
- Afficher `assets/images/image.png` comme avatar de profil quand aucun `avatarUrl` n'est renseigné.
- Déclarer l'asset dans `pubspec.yaml` pour qu'il soit empaqueté.
- Remplacer le contenu de l'écran de paramètres par la vue du mockup : AppBar "Profil", bouton d'options rond, carte de résumé, groupes de réglages.
- Conserver l'accès aux parcours existants de modification du profil et de changement de mot de passe.

**Non-Goals:**
- Changer le contrat API `GET /profile` / `PATCH /profile`.
- Permettre l'envoi ou la sélection d'une nouvelle image depuis l'écran.
- Implémenter les écrans cibles des entrées de réglages (adresses, commandes, langue, notifications, support, documents légaux, déconnexion).
- Modifier la barre de navigation inférieure globale (`screen_overview.dart`).

## Decisions

1. **Asset déclaré dans `pubspec.yaml`** : ajouter `assets/images/image.png` à la section `assets` afin qu'il soit packagé et accessible via `Image.asset`. Alternative : garder l'initiale de secours uniquement (rejeté, car l'utilisateur demande explicitement l'image asset).
2. **Logique d'affichage de l'avatar** : si `avatarUrl` est défini, afficher l'image distante ; sinon, afficher l'asset `assets/images/image.png` comme avatar par défaut. L'initiale reste le repli en cas d'échec de chargement. Alternative : toujours afficher l'asset (rejeté, car l'utilisateur ayant défini un avatar doit la voir).
3. **AppBar "Profil"** : titre aligné à gauche en gras, `automaticallyImplyLeading: false` (écran racine d'un onglet). Action unique : bouton rond "…" ouvrant un `PopupMenuButton` avec "Modifier le profil" et "Changer le mot de passe".
4. **Carte de résumé** : avatar 56, nom, email, icône crayon qui ouvre le mode édition. Les compteurs d'abonnés, la bio et la liste détaillée des champs sont retirés de la vue ; le formulaire d'édition conserve tous les champs.
5. **Groupes de réglages** : cartes blanches arrondies, lignes avec icône, libellé, sous-titre optionnel et chevron. Les entrées sans logique métier affichent un message "Bientôt disponible." au lieu d'ouvrir un écran vide.
6. **Libellés en français** comme le reste de l'application, malgré le mockup en anglais.
7. **Thème** : fond `0xFFF4F5F7` en clair, `palette.canvas` en sombre ; cartes blanches en clair, `palette.surface` en sombre.

## Risks / Trade-offs

- [L'asset absent de `pubspec.yaml` → image non affichée] → déclarer explicitement l'asset avant l'implémentation.
- [Taille de l'image non optimisée] → l'asset est fourni tel quel ; `fit: BoxFit.cover` et contraintes de taille dans `_ProfileAvatar`.
- [Entrées de réglages sans destination → attente utilisateur déçue] → message explicite "Bientôt disponible." tant que les écrans cibles n'existent pas.
- [Nouvel asset invisible après un hot reload] → relancer l'application après `flutter pub get`.
