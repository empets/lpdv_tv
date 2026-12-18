# Design

## Context

Voir proposal.md pour la motivation.

- `ContentDetailScreen` (`lib/feature/home/presentation/page/content_detail_screen.dart`) choisit le lecteur dans `_buildPlayer()` : un contrôleur YouTube existant (URL reconnue par `_youtubeVideoId`) donne un `YoutubePlayer` avec `progressIndicatorColor: MyColors.primaryOrange` ; sinon un `CustomVideoPlayer` (media_kit) avec `autoPlay: true` et `enablePip: false`.
- `CustomVideoPlayer` (`lib/feature/home/presentation/page/widget/custome_moove_player.dart`) a une seule présentation : libellé de vitesse en haut à gauche, icônes vitesse et volume en haut à droite, boutons −10 s / lecture / +10 s au centre, sans barre de progression ni temps affiché. Il est aussi utilisé par `VideoPlayerScreen` et par l'écran du direct.
- Un fichier vidéo direct (`.mp4`) ne peut pas être lu par `YoutubePlayer`, qui exige un identifiant de vidéo YouTube.
- Contrainte : « En ce moment » et « Les plus regardés » doivent présenter le même lecteur ; les autres écrans ne doivent pas changer.
- Le fichier contient environ 630 lignes d'ancien lecteur commentées avant la classe active.

## Goals / Non-Goals

**Goals:**

- Donner au lecteur maison, dans l'écran de détail, la présentation du lecteur YouTube : 16/9 sur fond noir, barre de progression orange, lecture/pause et temps en bas, plein écran.
- Conserver vitesse, volume, masquage automatique des commandes et lecture d'un autre contenu suggéré.
- Ne changer aucun autre écran.

**Non-Goals:**

- Remplacer media_kit ou `youtube_player_flutter` par une autre dépendance.
- Modifier `VideoPlayerScreen`, l'écran du direct ou le mode image-in-picture.
- Modifier les cartes de l'accueil (bouton lecture sur les contenus sans vidéo) ou le tri de « Les plus regardés ».

## Decisions

### Une présentation optionnelle sur `CustomVideoPlayer` plutôt qu'un nouveau widget

Ajouter un paramètre `youTubeLook` (booléen, `false` par défaut) à `CustomVideoPlayer`. Quand il vaut `true`, `_buildControls()` dessine la barre de commande du bas ; sinon le rendu actuel est conservé à l'identique.

- Pour : un seul lecteur, donc un seul cycle de vie du `Player` media_kit, une seule gestion des abonnements et de `dispose`.
- Alternative écartée : un second widget dédié à l'écran de détail. Il dupliquerait l'initialisation et la libération du lecteur, déjà délicates (démontage pendant l'initialisation).

### Activation uniquement depuis `ContentDetailScreen`

Seul `_buildPlayer()` de l'écran de détail passe `youTubeLook: true`. `VideoPlayerScreen` et le direct n'utilisent pas le paramètre et gardent leur rendu.

- Pour : respecte la demande (détail des contenus) et évite une régression sur les écrans non concernés.
- Alternative écartée : changer le rendu par défaut partout. Plus simple, mais modifie des écrans que personne n'a demandé à modifier.

### Barre de progression et temps

La barre du bas contient, dans l'ordre : temps écoulé, barre de progression (piste orange, poignée orange), durée totale, puis bouton plein écran à droite. La valeur de la barre suit `_position` borné à `_duration`, comme `progressPercent` déjà calculé ; le déplacement appelle `player.seek`. `_duration` inconnu (zéro) : barre désactivée et durée affichée `0:00`. Le formatage réutilise le format minutes:secondes (heures ajoutées si nécessaire).

### Boutons −10 s / +10 s

En mode `youTubeLook`, les boutons −10 s / +10 s au centre ne sont pas affichés : le lecteur YouTube ne les a pas. Les méthodes `_rewind10Seconds` et `_forward10Seconds` restent utilisées par le rendu par défaut.

### Plein écran

Le bouton plein écran ouvre `_FullscreenPlayer`, déjà présent dans le fichier mais aujourd'hui inutilisé (`_openFullscreen` est commenté). `_FullscreenPlayer` reçoit le `Player` et le `VideoController` existants ; aucun second lecteur n'est créé.

### Vitesse et volume

Les deux boutons restent en haut à droite et ouvrent les feuilles existantes (`_showSpeedDialog`, `_showVolumeDialog`). Le libellé de vitesse en haut à gauche est masqué en mode `youTubeLook`, le lecteur YouTube n'en affichant pas.

### Masquage des commandes

Conserver la règle actuelle : masquage 3 secondes après une action ou le démarrage de la lecture, réaffichage au toucher. Aujourd'hui le masquage n'est déclenché que par `_showControlsTemporarily()` ; en mode `youTubeLook`, il est aussi déclenché lorsque le flux `playing` passe à `true`.

## Risks / Trade-offs

- [La ressemblance avec le lecteur YouTube reste approximative (polices, animations différentes).] → La présentation reprend les mêmes éléments et la couleur d'accent ; c'est l'objectif demandé.
- [Un appui sur la barre de progression ou les boutons déclenche aussi le `GestureDetector` du lecteur et masque les commandes.] → Les commandes capturent leur propre geste ; vérifier au moment de l'implémentation.
- [Le plein écran affiche un `Video` lié au même contrôleur que la vue réduite restée montée en dessous.] → `Navigator.push` avec route opaque ; la vue réduite est recouverte. À vérifier sur l'appareil.
- [media_kit ne fournit pas la durée tant que la vidéo n'est pas chargée.] → Barre désactivée et durée `0:00` tant que `_duration` est nul.
- [Rebonds de `setState` à chaque changement de position.] → Comportement déjà présent, inchangé.
