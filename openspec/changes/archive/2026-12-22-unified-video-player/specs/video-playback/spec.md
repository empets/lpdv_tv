# Spec Delta

## Purpose

Fournit un lecteur vidéo unique pour toute la lecture vidéo dans l'application (contenus YouTube, flux directs/HLS, direct en ligne) afin d'offrir un comportement et un rendu homogènes sur tous les écrans.

## ADDED Requirements

### Requirement: Lecteur vidéo unique pour toute l'application
L'application SHALL utiliser un même composant lecteur vidéo pour toute lecture vidéo in-app : vidéo d'un contenu dans l'écran de détail, vidéo de l'écran lecteur (hero) et flux HLS du direct.

#### Scenario: Lecture d'une vidéo de contenu
- **WHEN** l'utilisateur lance la lecture d'une vidéo depuis l'écran de détail d'un contenu
- **THEN** la vidéo est lue dans le composant lecteur vidéo unique (même conteneur et même comportement de lecture) que l'URL soit YouTube ou directe/HLS

#### Scenario: Lecture depuis l'écran lecteur
- **WHEN** l'utilisateur ouvre `VideoPlayerScreen` pour une vidéo de slide
- **THEN** la vidéo est lue dans le même composant lecteur vidéo unique

#### Scenario: Lecture du direct HLS
- **WHEN** un direct actif dispose d'une URL HLS non externe
- **THEN** le direct est lu dans le même composant lecteur vidéo unique en mode direct

#### Scenario: Direct sur plateforme externe
- **WHEN** l'URL du direct actif pointe vers YouTube ou Facebook
- **THEN** le comportement existant est conservé : le direct est ouvert via le handler externe et non lu dans le lecteur in-app

### Requirement: Prise en charge des sources YouTube et directes/HLS
Le composant lecteur unique SHALL accepter les URLs YouTube (`youtube.com/watch`, `youtu.be`, `shorts`, `embed`, `live`) et les URLs de média direct/HLS, et exposer les options `title`, `autoPlay`, `isLive`, `enablePip`.

#### Scenario: URL YouTube reconnue
- **WHEN** une URL `https://www.youtube.com/watch?v=<id>` ou `https://youtu.be/<id>` (ou ses variantes `shorts`, `embed`, `live`) est fournie au lecteur
- **THEN** l'identifiant vidéo est extrait et la lecture est assurée par la source YouTube intégrée au lecteur unique

#### Scenario: URL directe ou HLS
- **WHEN** une URL de fichier vidéo ou de flux HLS est fournie au lecteur
- **THEN** la lecture est assurée par la source média du lecteur unique, avec les options `autoPlay` et `isLive` transmises

#### Scenario: URL invalide ou non reconnue
- **WHEN** l'URL fournie est vide ou invalide
- **THEN** le lecteur affiche un état d'erreur discret sans faire planter l'écran

### Requirement: Détection d'URL centralisée
L'application SHALL centraliser la reconnaissance des URLs YouTube et l'extraction/validation de l'identifiant vidéo dans un utilitaire partagé, utilisé uniquement par le lecteur vidéo unique.

#### Scenario: Extraction de l'identifiant YouTube
- **WHEN** une URL YouTube valide (watch, youtu.be, shorts, embed, live) est analysée
- **THEN** l'utilitaire retourne l'identifiant vidéo de 11 caractères attendu

#### Scenario: URL non YouTube
- **WHEN** une URL directe/HLS ou une URL YouTube invalide est analysée
- **THEN** l'utilitaire indique qu'il ne s'agit pas d'une vidéo YouTube valide et le lecteur utilise la source média directe

### Requirement: Cycle de vie homogène entre les contenus
Le composant lecteur vidéo unique SHALL libérer ses ressources à la destruction de l'écran et lors du changement de contenu lu.

#### Scenario: Changement de contenu dans l'écran de détail
- **WHEN** l'utilisateur sélectionne un autre contenu depuis la liste « Prédications » de l'écran de détail
- **THEN** l'ancien lecteur est libéré et un nouveau lecteur est initialisé pour le nouveau contenu sans lecture simultanée

#### Scenario: Fermeture du lecteur
- **WHEN** l'utilisateur quitte l'écran de lecture ou ferme la vidéo en cours
- **THEN** le lecteur est arrêté et ses ressources sont libérées
