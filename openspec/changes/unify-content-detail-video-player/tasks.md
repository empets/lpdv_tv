# Tasks

## 1. Lecteur maison : présentation « style YouTube »

- [ ] 1.1 Ajouter à `CustomVideoPlayer` (`lib/feature/home/presentation/page/widget/custome_moove_player.dart`) un paramètre `youTubeLook` (booléen, `false` par défaut) et vérifier que `flutter analyze` ne signale aucune erreur et que `VideoPlayerScreen` compile sans modification.
- [ ] 1.2 Dans `_buildControls()`, quand `youTubeLook` vaut `true`, remplacer la rangée centrale (−10 s / lecture / +10 s) par une seule commande lecture/pause et masquer le libellé de vitesse en haut à gauche ; vérifier sur l'appareil que le rendu par défaut (`youTubeLook` à `false`) est inchangé.
- [ ] 1.3 Ajouter la barre du bas (temps écoulé, barre de progression orange, durée totale, bouton plein écran) active seulement quand `youTubeLook` vaut `true` ; vérifier que la barre suit la lecture, que le déplacement cherche la bonne position et que la barre est désactivée tant que la durée est inconnue.
- [ ] 1.4 Brancher le bouton plein écran sur `_FullscreenPlayer` avec le `Player` et le `VideoController` existants et vérifier sur l'appareil que le plein écran affiche la vidéo, se ferme avec le bouton de fermeture et que la lecture reprend en vue réduite.
- [ ] 1.5 Déclencher `_showControlsTemporarily()` quand le flux `playing` passe à `true` en mode `youTubeLook` et vérifier que les commandes disparaissent environ 3 secondes après le début de la lecture et réapparaissent au toucher.

## 2. Écran de détail d'un contenu

- [ ] 2.1 Dans `_buildPlayer()` de `ContentDetailScreen` (`lib/feature/home/presentation/page/content_detail_screen.dart`), passer `youTubeLook: true` au `CustomVideoPlayer` et vérifier avec `flutter analyze` que le fichier ne signale aucune erreur.
- [ ] 2.2 Vérifier sur l'appareil, depuis « Les plus regardés », qu'une vidéo à fichier direct s'affiche en 16/9 sur fond noir avec barre de progression orange, lecture/pause, temps et plein écran, et que les boutons vitesse et volume en haut à droite ouvrent bien leurs feuilles.

## 3. Vérification

- [ ] 3.1 Vérifier sur l'appareil, depuis « En ce moment », qu'une vidéo YouTube s'affiche avec les mêmes éléments (16/9, barre orange, lecture/pause, temps, plein écran) et que la présentation est semblable à celle de la vidéo à fichier direct.
- [ ] 3.2 Vérifier sur l'appareil que les boutons « Regarder la vidéo », « Fermer la vidéo » et « Écouter l'audio » se comportent comme avant, y compris pour un contenu sans vidéo, et que la lecture d'un contenu suggéré affiche la même présentation.
- [ ] 3.3 Vérifier sur l'appareil que `VideoPlayerScreen` et l'écran du direct affichent le lecteur maison inchangé.
- [ ] 3.4 Exécuter `flutter analyze` et `flutter test` et vérifier qu'aucune erreur ni régression n'apparaît.
