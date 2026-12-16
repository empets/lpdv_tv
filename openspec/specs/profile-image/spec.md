# profile-image

## Purpose

Permet à l'utilisateur d'afficher son image de profil dans l'écran de paramètres en utilisant l'image asset fournie, avec une gestion de cas de dégradation, au sein d'une vue "Profil" en liste de réglages.

## Requirements

### Requirement: Avatar affiché depuis l'image asset

L'écran de paramètres SHALL afficher l'avatar de l'utilisateur à partir de l'image asset `assets/images/image.png` quand l'utilisateur n'a pas d'URL d'avatar définie.

#### Scenario: Affichage de l'image asset comme avatar par défaut

- **WHEN** l'utilisateur ouvre l'écran de paramètres sans `avatarUrl` renseigné
- **THEN** le système affiche `assets/images/image.png` comme avatar de profil

#### Scenario: Préservation de l'URL d'avatar quand elle existe

- **WHEN** l'utilisateur a un `avatarUrl` défini dans son profil
- **THEN** le système affiche l'image distante de cet URL plutôt que l'asset local

#### Scenario: Repli quand l'image ne se charge pas

- **WHEN** l'image distante ou l'asset ne peut pas être chargé
- **THEN** le système affiche l'initiale du nom de l'utilisateur

### Requirement: Vue Profil en liste de réglages

L'écran de paramètres SHALL présenter une barre de titre "Profil", une carte de résumé du compte et deux groupes de réglages, avec des libellés en français.

#### Scenario: En-tête de l'écran

- **WHEN** l'utilisateur ouvre l'écran de paramètres
- **THEN** le système affiche le titre "Profil" à gauche
- **AND** affiche un bouton d'options rond à droite

#### Scenario: Options du compte

- **WHEN** l'utilisateur ouvre le bouton d'options
- **THEN** le système propose "Modifier le profil" et "Changer le mot de passe"

#### Scenario: Carte de résumé du compte

- **WHEN** le profil est chargé
- **THEN** le système affiche l'avatar, le nom et l'email de l'utilisateur dans une carte
- **AND** une icône d'édition ouvre le formulaire de modification du profil

#### Scenario: Groupes de réglages

- **WHEN** l'utilisateur affiche l'écran de paramètres
- **THEN** le système affiche un premier groupe avec "Carnet d'adresses", "Historique des commandes", "Langue" et "Notifications"
- **AND** un second groupe avec "Changer le mot de passe", "Nous contacter", "Aide", "Politique de confidentialité", "Conditions générales" et "Se déconnecter"

#### Scenario: Entrée sans destination

- **WHEN** l'utilisateur touche une entrée dont l'écran cible n'existe pas encore
- **THEN** le système affiche le message "Bientôt disponible."
