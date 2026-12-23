# Spec Delta — profile-settings-ui

## MODIFIED Requirements

### Requirement: Regroupement des réglages par sections

L'écran Paramètres SHALL organiser les actions en sections titrées : Préférences (Notifications, Thème), Sécurité & support (Changer le mot de passe, Nous contacter, Site web) et Session (Se déconnecter).

#### Scenario: Affichage des sections et actions

- **WHEN** l'utilisateur ouvre l'écran Paramètres
- **THEN** les sections « Préférences », « Sécurité & support » et « Session » sont visibles avec leurs cartes arrondies et séparateurs
- **AND** chaque action conserve son libellé exact : « Notifications », « Thème », « Changer le mot de passe », « Nous contacter », « Site web », « Se déconnecter »

#### Scenario: Action destructive distincte

- **WHEN** la tuile « Se déconnecter » est affichée
- **THEN** elle se distingue visuellement des autres actions par une couleur rouge (icône/texte/fond) sans modifier son comportement de déconnexion
