# profile-settings-ui

## Purpose

Définit la présentation et l'ergonomie de l'écran Paramètres/Compte de l'application, organisé en sections claires (profil, préférences, sécurité & support, session) tout en conservant toutes les actions existantes.

## Requirements

### Requirement: En-tête et carte de profil modernisés

L'écran Paramètres SHALL afficher un en-tête de page clair et une carte de profil mettant en valeur l'avatar, le nom, l'email et l'action de modification, en respectant les thèmes clair et sombre.

#### Scenario: Affichage du profil chargé

- **WHEN** l'utilisateur connecté ouvre l'écran Paramètres et que le profil est chargé
- **THEN** la carte de profil affiche le nom, l'email et l'avatar (`avatarUrl` ou repli par initiales/image) dans une carte mise en valeur
- **AND** une action explicite « Modifier » (icône avec libellé ou bouton) permet d'ouvrir l'édition du profil

#### Scenario: Profil en cours de chargement

- **WHEN** le profil est en cours de chargement
- **THEN** la carte affiche un état de chargement discret sans casser la mise en page

### Requirement: Regroupement des réglages par sections

L'écran Paramètres SHALL organiser les actions en sections titrées : Préférences (Notifications, Thème), Sécurité & support (Changer le mot de passe, Nous contacter, Site web) et Session (Se déconnecter).

#### Scenario: Affichage des sections et actions

- **WHEN** l'utilisateur ouvre l'écran Paramètres
- **THEN** les sections « Préférences », « Sécurité & support » et « Session » sont visibles avec leurs cartes arrondies et séparateurs
- **AND** chaque action conserve son libellé exact : « Notifications », « Thème », « Changer le mot de passe », « Nous contacter », « Site web », « Se déconnecter »

#### Scenario: Action destructive distincte

- **WHEN** la tuile « Se déconnecter » est affichée
- **THEN** elle se distingue visuellement des autres actions par une couleur rouge (icône/texte/fond) sans modifier son comportement de déconnexion

### Requirement: Conservation des actions existantes

La retouche visuelle SHALL préserver à l'identique la navigation et les comportements de chaque action de l'écran Paramètres.

#### Scenario: Ouverture des écrans associés

- **WHEN** l'utilisateur tape sur « Notifications », « Changer le mot de passe » ou l'action « Modifier » du profil
- **THEN** l'écran correspondant (`NotificationScreen`, `ChangePasswordScreen`, `EditProfileScreen`) s'ouvre comme auparavant

#### Scenario: Contact et site web

- **WHEN** l'utilisateur tape sur « Nous contacter » ou « Site web »
- **THEN** l'appel téléphonique ou l'ouverture du site dans `_WebsiteScreen` se comporte comme auparavant

#### Scenario: Déconnexion

- **WHEN** l'utilisateur tape sur « Se déconnecter »
- **THEN** la déconnexion via `LogoutBloc` et la redirection vers l'écran de connexion fonctionnent comme auparavant

### Requirement: Lisibilité et adaptation à l'écran

L'écran Paramètres SHALL rester lisible et utilisable sur petits écrans et en thème sombre, avec des zones tactiles confortables et un défilement fluide.

#### Scenario: Petit écran et thème sombre

- **WHEN** l'écran est affiché sur un petit écran ou en thème sombre
- **THEN** les textes, icônes et bordures utilisent la palette active avec un contraste lisible et aucun débordement
- **AND** la liste des réglages reste défilable sans masquer d'action
