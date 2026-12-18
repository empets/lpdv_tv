# Proposal

## Why

Sur l'écran d'accueil, toutes les sections vidéo (« Les plus regardés », « En ce moment ») ouvrent le même écran de détail (`ContentDetailScreen`), mais le lecteur affiché n'a pas le même aspect selon le contenu. Les vidéos d'« En ce moment » sont des liens YouTube et s'affichent dans le lecteur YouTube (barre de progression orange, lecture en bas) ; « Les plus regardés » contient un fichier vidéo direct (`.mp4`) qui s'affiche dans le lecteur maison, avec une autre interface (boutons ±10 s au centre, vitesse et volume en haut, pas de barre de progression). L'utilisateur perçoit deux lecteurs différents pour une même action.

## What Changes

- Dans l'écran de détail d'un contenu, la lecture d'une vidéo hors YouTube utilise une présentation alignée sur celle du lecteur YouTube déjà utilisé pour les vidéos YouTube : format 16/9 sur fond noir, barre de progression orange, commande lecture/pause et temps écoulé / durée totale en bas, commande plein écran.
- Les commandes vitesse et volume restent disponibles dans ce lecteur, en haut à droite.
- Les commandes se masquent automatiquement pendant la lecture et réapparaissent au toucher.
- Le choix du lecteur reste inchangé : lien YouTube → lecteur YouTube, autre URL vidéo → lecteur maison. Les boutons « Regarder la vidéo » et « Écouter l'audio » gardent leur comportement actuel.
- Les autres écrans utilisant le lecteur maison (`VideoPlayerScreen`, direct) ne sont pas modifiés.

## Capabilities

### New Capabilities

Aucune.

### Modified Capabilities

- `home-catalog` : ajout d'une exigence sur la cohérence du lecteur vidéo de l'écran de détail d'un contenu.

## Impact

- `lib/feature/home/presentation/page/widget/custome_moove_player.dart` : nouvelle présentation « style YouTube » du lecteur maison (`CustomVideoPlayer`), activée par un paramètre optionnel.
- `lib/feature/home/presentation/page/content_detail_screen.dart` : activation de cette présentation pour la vidéo hors YouTube.
- Aucune modification d'API, de modèle, de bloc ou de dépendance (`media_kit` et `youtube_player_flutter` sont déjà présents).
- Vérification manuelle sur un appareil : la lecture vidéo (media_kit et WebView YouTube) ne se teste pas dans les tests widget existants.
