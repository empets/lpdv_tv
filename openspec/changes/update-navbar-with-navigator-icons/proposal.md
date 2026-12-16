## Why

La barre de navigation inférieure utilise encore des icônes Material par défaut (`Icons.home`, `Icons.person_outline`) et une seule icône SVG (`iconLiving`). L'utilisateur veut qu'elle ressemble à la maquette jointe (`assets/images/image.png`) en utilisant les icônes du dossier `assets/images/navigator/` (`icon_home-13`, `icon_live_streaming`, `icon_user`, `icon_arrow_left_`), tout en conservant les couleurs de base de l'application (bleu, orange, gris, blanc).

## What Changes

- Remplacer les icônes de la `BottomNavigationBar` dans `screen_overview.dart` par les SVG de `assets/images/navigator/`
- Conserver les couleurs de base (`MyColors.primaryOrange` sélectionnée, `palette.muted` non sélectionnée, fonds `palette.canvas`)
- Ajouter l'icône de retour (`arrow_back`) quand une page est pushée (navigation vers `LiveSreen` depuis `ViewMoreScreen`)
- Régénérer `assets.gen.dart` si nécessaire (déjà fait pour les 4 icônes navigator)

## Capabilities

### New Capabilities

- `navbar-navigator`: Barre de navigation inférieure utilisant les icônes SVG du dossier `assets/images/navigator/` avec les couleurs de base conservées

### Modified Capabilities

- (aucun — changement purement visuel, pas de changement d'exigence fonctionnelle)

## Impact

- `lib/screen_overview.dart`: reconstruction de la `BottomNavigationBar` avec les icônes navigator et le bouton de retour conditionnel
- `lib/gen/assets.gen.dart`: déjà mis à jour avec `iconHome13`, `iconLiveStreaming`, `iconUser`, `iconArrowLeft`
- `pubspec.yaml`: `assets/images/image.png` déjà déclaré comme asset
