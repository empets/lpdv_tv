# Spec Delta — dark-mode-ui

## Purpose

Définit l'adaptation visuelle de tous les écrans et composants de l'application au thème clair ou sombre actif, avec des surfaces, textes et contrôles lisibles et cohérents.

## ADDED Requirements

### Requirement: Tous les écrans utilisent la palette du thème actif

Chaque écran et widget de présentation SHALL résoudre ses fonds, surfaces, textes, bordures, séparateurs et ombres depuis la palette du thème actif, aussi bien en clair qu'en sombre.

#### Scenario: Accueil en thème sombre

- **WHEN** l'application est en thème sombre et l'utilisateur ouvre l'onglet Accueil
- **THEN** le fond, les sections, les cartes, les titres et les textes secondaires utilisent la palette sombre
- **AND** aucune surface ou texte clair fixe ne masque le contenu

#### Scenario: En direct en thème sombre

- **WHEN** l'application est en thème sombre et l'utilisateur ouvre l'onglet En direct
- **THEN** la barre supérieure, le fond et l'état vide ou erreur utilisent la palette sombre avec des textes lisibles

#### Scenario: Compte en thème sombre

- **WHEN** l'application est en thème sombre et l'utilisateur ouvre l'onglet Compte
- **THEN** l'en-tête, la carte de profil, les sections, les tuiles et les séparateurs utilisent la palette sombre

#### Scenario: Écrans de détail et listes en thème sombre

- **WHEN** l'utilisateur ouvre un contenu, un livre, un intervenant, une émission, la bibliothèque, les notifications ou l'édition du profil en thème sombre
- **THEN** chaque écran utilise les couleurs sombres pour ses fonds, cartes, textes et bordures

#### Scenario: Écrans d'authentification en thème sombre

- **WHEN** l'utilisateur affiche la connexion ou l'inscription en thème sombre
- **THEN** les fonds, champs de saisie, libellés, boutons secondaires et textes utilisent la palette sombre

### Requirement: Les composants Material suivent le thème actif

Les composants Material standard SHALL être configurés avec le thème clair ou sombre actif : barres d'application, barre de navigation inférieure, feuilles modales, dialogues, champs de saisie, cartes, tuiles, séparateurs, interrupteurs, boutons radio, sélecteurs de date et messages temporaires.

#### Scenario: Dialogue en thème sombre

- **WHEN** un dialogue s'ouvre en thème sombre
- **THEN** son fond, son titre, son contenu et ses boutons utilisent les couleurs sombres du thème avec un contraste lisible

#### Scenario: Feuille modale du sélecteur de thème en thème sombre

- **WHEN** le sélecteur de thème s'ouvre alors que le thème sombre est actif
- **THEN** la feuille modale, ses options et ses indicateurs de sélection utilisent la palette sombre

#### Scenario: Champs de formulaire en thème sombre

- **WHEN** un formulaire (connexion, inscription, profil, mot de passe) est affiché en thème sombre
- **THEN** les champs utilisent un fond, une bordure, un texte saisi et un texte d'aide adaptés au thème sombre

#### Scenario: Sélecteur de date et barre de navigation

- **WHEN** l'utilisateur ouvre un sélecteur de date ou affiche la barre de navigation inférieure en thème sombre
- **THEN** ces composants utilisent les couleurs sombres du thème actif

### Requirement: Les couleurs intentionnelles sont préservées

Les couleurs fixes SHALL rester limitées aux éléments dont le contraste ne dépend pas du thème : dégradés et textes posés sur des images ou vidéos, contrôles du lecteur, couleurs de marque, états sémantiques (succès, erreur, avertissement, information), action destructive et couleurs d'avatars.

#### Scenario: Cartes média et hero en thème sombre

- **WHEN** une carte média, un slide hero ou un lecteur vidéo est affiché en thème sombre
- **THEN** les dégradés sombres, textes blancs et contrôles du lecteur restent lisibles sur l'image ou la vidéo
- **AND** les couleurs d'accent orange et bleu de la marque restent inchangées

#### Scenario: Couleurs sémantiques

- **WHEN** une alerte, l'action « Se déconnecter » ou un indicateur de succès/avertissement est affiché
- **THEN** ses couleurs sémantiques (rouge, vert, jaune, information) restent reconnaissables dans les deux thèmes

### Requirement: Aucune surface ou texte clair fixe dans les zones thématisées

Les surfaces et textes des zones thématisées SHALL utiliser la palette active ; les fonds clairs fixes tels que `0xFFF4F5F7`, `Colors.white` ou les tokens de palette claire SHALL ne pas subsister sur les fonds, cartes, textes ou bordures des écrans en thème sombre.

#### Scenario: Bascule vers le thème sombre

- **WHEN** l'utilisateur passe du thème clair au thème sombre puis parcourt les onglets Accueil, En direct et Compte
- **THEN** aucune surface principale ne reste blanche ou gris clair fixe
- **AND** aucun texte principal ne reste noir fixe sur fond sombre

#### Scenario: Uniformité des palettes

- **WHEN** un écran, un formulaire partagé ou une alerte est affiché dans l'un des deux thèmes
- **THEN** il résout ses couleurs depuis la même palette applicative que les autres écrans, sans palette parallèle divergente

### Requirement: Les barres système et les contrastes suivent le thème

L'application SHALL adapter la luminosité des icônes des barres système au thème actif et SHALL garantir un contraste lisible entre textes, icônes, surfaces et bordures dans les deux thèmes.

#### Scenario: Barres système en thème sombre

- **WHEN** l'application est en thème sombre
- **THEN** les icônes de la barre d'état et de la barre de navigation système sont claires sur fond sombre

#### Scenario: Barres système en thème clair

- **WHEN** l'application est en thème clair
- **THEN** les icônes des barres système sont sombres sur fond clair

#### Scenario: Lisibilité des textes secondaires

- **WHEN** un écran affiche des textes secondaires, des libellés de formulaire ou des bordures en thème sombre
- **THEN** ces éléments restent distincts du fond et lisibles
