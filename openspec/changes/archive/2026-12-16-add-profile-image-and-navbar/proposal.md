## Why

L'utilisateur veut personnaliser l'écran de paramètres du profil (`lib/feature/auth/presentation/page/parametres_screen.dart`) en affichant son avatar depuis `assets/images/image.png` et en modifiant la barre de navigation. Aujourd'hui l'écran affiche une initiale de secours quand aucun `avatarUrl` n'est renseigné, sans utiliser l'image asset fournie, et la nav bar n'est pas adaptée à ce contexte.

Une maquette fournie décrit la vue cible : un écran "Profil" en liste de réglages, avec une carte de résumé du compte et deux groupes d'entrées, à la place de la carte d'en-tête et de la liste de champs actuelle.

## What Changes

- Afficher `assets/images/image.png` comme avatar de profil sur l'écran de paramètres.
- Remplacer le contenu de l'écran par la vue "Profil" de la maquette : AppBar "Profil", bouton d'options rond, carte de résumé (avatar, nom, email, édition) et deux groupes de réglages.
- Conserver l'accès aux parcours existants : modification du profil et changement du mot de passe.

## Capabilities

### New Capabilities

- `profile-image`: Affichage de l'image de profil asset et de la vue "Profil" en liste de réglages dans l'écran de paramètres.

### Modified Capabilities

- `profile-social`: L'interface de présentation du profil gagne un affichage d'image asset ; le contrat API (`GET /profile`, `PATCH /profile`) ne change pas.

## Impact

- `lib/feature/auth/presentation/page/parametres_screen.dart` (vue "Profil" : AppBar, carte de résumé, groupes de réglages, avatar asset).
- `assets/images/image.png` (nouvel asset, déclaré dans `pubspec.yaml`).
- `pubspec.yaml` (déclaration de l'asset).
