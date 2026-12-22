# Proposal — intervenants-home-detail

## Why

Le site https://laparoledevie.tv/speakers met en avant les intervenants de Laparoledevie TV (orateurs et animateurs) avec une fiche détaillée par personne (biographie, église de rattachement, réseaux sociaux, contenus). L'application Flutter n'expose aujourd'hui aucun service ni vue pour les intervenants : l'entité `Intervenant` n'existe que comme objet imbriqué dans un contenu, et l'accueil ne présente pas de section « Nos intervenants ». Il manque donc le service, la section d'accueil et l'écran de détail vers lesquels diriger l'utilisateur lorsqu'il touche un intervenant.

## What Changes

- Ajouter la consommation de `GET /intervenants` (public, `lang=fr`) renvoyant la liste des intervenants (tableau non paginé : `id`, `name`, `slug`, `title`, `roles` `orateur`/`animateur`, `bio`, `photoUrl`, `coverUrl`, `churchId`, `contentsCount`, contacts, `socials`).
- Ajouter la consommation de `GET /intervenants/{idOrSlug}` (public, `lang=fr`) renvoyant la fiche complète, enrichie de l'objet `church` (nom, adresse, ville, pays, photo, etc.).
- Ajouter la consommation des contenus d'un intervenant via `GET /contents?intervenantId=<uuid>&lang=fr` (endpoint existant `GET /contents`, paramètre `intervenantId`).
- Créer le service, le repository et les usecases `intervenants` (liste et détail), avec modèles/entités `Intervenant`, `IntervenantChurch`, `IntervenantSocials` (extension de l'entité existante ou feature dédiée).
- Ajouter dans `HomeScreen` une section « Nos intervenants » : rangée horizontale de cartes (photo, nom, titre/rôle), états chargement/vide/erreur discrets cohérents avec les autres sections, et navigation vers la fiche au tap.
- Créer l'écran de détail d'un intervenant (`IntervenantDetailScreen`) : couverture/photo, titre et nom, rôles, biographie complète, église de rattachement, réseaux sociaux et coordonnées si renseignés, et liste de ses contenus (`GET /contents?intervenantId=...`) ouvrant l'écran de détail de contenu existant.
- Ajouter une nouvelle capacité spec `intervenants`.

## Capabilities

### New Capabilities

- `intervenants`: Liste des intervenants sur l'accueil (« Nos intervenants »), consultation de la fiche détaillée d'un intervenant et de ses contenus.

### Modified Capabilities

- None.

## Impact

- Contrat API : `api/lpdv-mobile.openapi.json` (`GET /intervenants`, `GET /intervenants/{idOrSlug}`, `GET /contents?intervenantId=...` déjà déclarés, publics `security: []`). Aucune modification serveur requise.
- Client mobile Flutter : feature `intervenants` (service distant, repository, usecases, bloc liste, bloc détail), extension du modèle/entité `Intervenant` (`church`, `socials`), nouvelle section dans `HomeScreen`, nouvel écran `IntervenantDetailScreen`, extension de `ContentsRemoteService`/`ContentsRepository`/`ContentsQuery` avec `intervenantId`.
- Hors périmètre : page annuaire complète `/speakers` avec filtres Tous/Orateurs/Animateurs, abonnement/suivi d'un intervenant (« S'abonner »), bibliographie/auteur librairie, fiche église (`/churches`), édition/admin.
