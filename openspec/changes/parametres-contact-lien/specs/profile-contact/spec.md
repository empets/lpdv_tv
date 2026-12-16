## Purpose

L'utilisateur peut contacter le support par email et ouvrir le site web de l'application sans quitter l'application.

## ADDED Requirements

### Requirement: L'utilisateur peut envoyer un email au support

Le système SHALL ouvrir l'application email par défaut avec l'adresse `info@laparoledevie.tv` pré-remplie lorsque l'utilisateur clique sur la ligne « Nous contacter ».

#### Scenario: Envoi d'email depuis Paramètres
- **WHEN** l'utilisateur clique sur « Nous contacter » dans l'écran Paramètres
- **THEN** l'application email s'ouvre avec l'adresse `info@laparoledevie.tv` pré-remplie

### Requirement: L'utilisateur peut ouvrir le site web dans l'application

Le système SHALL ouvrir le lien `www.laparoledevie.tv` dans une WebView intégrée lorsque l'utilisateur clique sur la ligne « Site web », l'utilisateur restant dans l'application.

#### Scenario: Ouverture du site web depuis Paramètres
- **WHEN** l'utilisateur clique sur « Site web » dans l'écran Paramètres
- **THEN** une WebView intégrée affiche `www.laparoledevie.tv/home` et l'utilisateur reste dans l'application
