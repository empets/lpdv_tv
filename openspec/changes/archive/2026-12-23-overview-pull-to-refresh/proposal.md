# Proposal — overview-pull-to-refresh

## Why

Dans `OverviewScreen` (`lib/screen_overview.dart`), le `RefreshIndicator` est déjà présent mais son `onRefresh` est vide : tirer vers le bas n'actualise aucune donnée. Les onglets Accueil, En direct et Compte gardent donc des contenus potentiellement obsolètes jusqu'à ce que l'utilisateur change d'écran ou relance l'application.

## What Changes

- Rendre le pull-to-refresh de `OverviewScreen` fonctionnel : le geste relance les requêtes de l'onglet actif (Accueil, En direct ou Compte).
- Accueil : redéclencher tous les chargements de l'écran (hero, catégories/contenus, bibliothèque, populaires, événements à venir, teaser direct, intervenants).
- En direct : recharger le catalogue des directs (et les compteurs associés) ainsi que les rappels de l'utilisateur connecté.
- Compte : recharger le profil via `ProfileSettingsBloc`.
- Garantir que le geste est disponible sur chaque onglet même lorsque le contenu est plus court que l'écran (états vide, erreur ou chargement).
- Ne pas recharger les onglets masqués par l'`IndexedStack` : seule la page visible est actualisée.
- Ajouter des tests widget/bloc ciblés vérifiant le déclenchement des rechargements sur chaque onglet.

## Capabilities

### New Capabilities

- `overview-refresh`: comportement du pull-to-refresh de l'écran principal (`OverviewScreen`) et rechargement des données de l'onglet actif (Accueil, En direct, Compte).

### Modified Capabilities

- Aucune.

## Impact

- Client mobile Flutter : `lib/screen_overview.dart`, `lib/feature/home/presentation/page/home_screen.dart`, `lib/feature/live/live_screen.dart`, `lib/feature/auth/presentation/page/parametres_screen.dart`, éventuellement un petit utilitaire de signal de refresh partagé.
- Tests : nouveau test ciblé sur le pull-to-refresh de l'`OverviewScreen` (widget test avec BLoC mockés) ; les écrans restent utilisables seuls sans signal de refresh.
- Aucun changement d'API, de contrat serveur, de dépendance ou de logique métier des BLoC.
