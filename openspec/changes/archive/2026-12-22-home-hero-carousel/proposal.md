# Proposal — home-hero-carousel

## Why

Sur https://laparoledevie.tv/home, la première section est un carrousel plein cadre qui défile automatiquement d'une slide à l'autre (durée par slide fournie par `durationSeconds`), avec image ou vidéo de fond, titre/description et boutons d'action. Dans l'application, `_buildHero` de `HomeScreen` n'affiche que `slides.first` et le service `GET /slides` ne mappe pas correctement les champs réels de l'API (`imageUrl`, `videoUrl`, `cta1Label`, `cta2Label`, `order`, `isActive`) : l'image, la vidéo et les CTA des slides sont donc perdus. Il faut réparer le service de slides et remplacer la vue unique par un carrousel auto-défilant fidèle à la section du site.

## What Changes

- Corriger le service de slides existant (`GET /slides?lang=fr`) pour mapper correctement la réponse réelle : `id`, `title`, `description`, `imageUrl` → `image`, `videoUrl` → `video`, `cta1Label` → `cta1`, `cta2Label` → `cta2`, `cta1Link`, `cta2Link`, `durationSeconds`, `order`, `isActive`, `translations`.
- Filtrer les slides actives (`isActive`) et les trier par `order` avant affichage.
- Remplacer l'affichage de la première slide dans `_buildHero` par un carrousel auto-défilant (`PageView` + minuteur) utilisant toutes les slides actives :
  - défilement automatique vers la slide suivante après `durationSeconds` (valeur de repli si absente/invalide, bouclage à la fin) ;
  - support du glissement manuel et d'indicateurs de position, avec réinitialisation du minuteur à chaque changement de slide ;
  - rendu de chaque slide : fond image ou vidéo (poster + bouton lecture ouvrant le lecteur vidéo existant), titre/description s'ils sont renseignés, CTA 1 et CTA 2 ;
  - navigation des CTA à partir des URLs complètes du site (`/live`, `/contents`, `/library`, etc.) vers les écrans existants ;
  - conservation du hero statique de repli au chargement / erreur / liste vide, et libération du minuteur/contrôleur au démontage.
- Ajouter une nouvelle capacité spec `home-hero`.

## Capabilities

### New Capabilities

- `home-hero`: Chargement et mapping des slides de la page d'accueil via `GET /slides` et affichage d'un carrousel auto-défilant dans le hero de `HomeScreen`.

### Modified Capabilities

- None.

## Impact

- Contrat API : `GET /slides` (`lang=fr`, public) déjà déclaré dans `api/lpdv-mobile.openapi.json` ; réponse réelle enrichie de `imageUrl`/`videoUrl`/`cta1Label`/`cta2Label`/`order`/`isActive`/`translations`.
- Client mobile Flutter : `HomeHeroSlideModel`/`HomeHeroSlide` (mapping JSON, `order`, `isActive`), `HomeRemoteServiceImpl.getSlides` (paramètre `lang=fr`), repository/bloc home hero (filtrage/tri), nouveau widget de carrousel utilisé dans `HomeScreen._buildHero`, navigation CTA mise à jour.
- Aucune modification serveur requise.
