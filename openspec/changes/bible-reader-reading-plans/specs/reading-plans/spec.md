# Spec Delta

## Purpose

Permet à l'utilisateur de découvrir des plans de lecture biblique, d'en consulter le détail jour par jour, de démarrer un plan et de suivre sa progression.

## ADDED Requirements

### Requirement: Liste des plans de lecture
L'application SHALL charger les plans via `GET /reading-plans` et afficher pour chacun le titre, la description, la durée en jours et, lorsque `progress` est présent, la progression de l'utilisateur (`currentDay`, `completedCount`).

#### Scenario: Affichage de la liste des plans
- **WHEN** l'utilisateur ouvre la liste des plans de lecture
- **THEN** l'application appelle `GET /reading-plans` avec le jeton Bearer et affiche les plans avec titre, description et durée

#### Scenario: Plan avec progression
- **WHEN** un plan comporte un objet `progress`
- **THEN** l'application affiche la progression du plan (jours complétés sur la durée totale et jour courant)

#### Scenario: Plan sans progression
- **WHEN** un plan ne comporte pas de progression
- **THEN** l'application affiche le plan sans indicateur de progression et propose son ouverture

#### Scenario: Liste vide ou échec
- **WHEN** `GET /reading-plans` retourne une liste vide ou échoue
- **THEN** l'application affiche un état vide ou un message d'erreur avec une action Réessayer

### Requirement: Détail d'un plan de lecture
L'application SHALL charger le détail d'un plan via `GET /reading-plans/{slug}` et afficher ses jours (`dayNumber`, `title`, `references` avec livre et chapitres, `notes`) ainsi que la progression utilisateur éventuelle.

#### Scenario: Ouverture du détail d'un plan
- **WHEN** l'utilisateur sélectionne un plan dans la liste
- **THEN** l'application appelle `GET /reading-plans/{slug}` et affiche les jours du plan avec leurs références de lecture

#### Scenario: Échec du chargement du détail
- **WHEN** `GET /reading-plans/{slug}` échoue
- **THEN** l'application affiche un message d'erreur avec une action Réessayer

### Requirement: Démarrer un plan de lecture
L'application SHALL proposer l'action « Commencer » lorsqu'un plan n'a pas de progression utilisateur et appeler `POST /reading-plans/{slug}/start` pour démarrer le plan.

#### Scenario: Démarrer un plan non commencé
- **WHEN** l'utilisateur tape sur « Commencer » et que l'API répond avec la progression initiale
- **THEN** l'application applique la progression retournée et remplace l'action « Commencer » par le suivi du plan

#### Scenario: Échec du démarrage
- **WHEN** `POST /reading-plans/{slug}/start` échoue
- **THEN** l'application signale l'erreur et le plan reste à l'état non commencé

### Requirement: Marquer un jour comme lu
L'application SHALL permettre de valider un jour d'un plan démarré en appelant `POST /reading-plans/{slug}/progress` avec le corps `{day}` et mettre à jour l'affichage à partir de la progression retournée.

#### Scenario: Valider un jour
- **WHEN** l'utilisateur valide un jour non complété d'un plan démarré
- **THEN** l'application appelle `POST /reading-plans/{slug}/progress` avec le numéro du jour et marque le jour comme complété avec la progression renvoyée

#### Scenario: Jour déjà complété
- **WHEN** un jour figure déjà dans `completedDays`
- **THEN** l'application l'affiche comme complété et n'envoie pas de nouvelle requête de progression pour ce jour

#### Scenario: Échec de la validation d'un jour
- **WHEN** `POST /reading-plans/{slug}/progress` échoue
- **THEN** l'application signale l'erreur et conserve la progression précédente

### Requirement: Accès aux plans de lecture
L'application SHALL rendre les plans de lecture accessibles depuis le lecteur biblique et depuis un CTA de slide de la une ciblant `/reading-plans`.

#### Scenario: Accès depuis le lecteur biblique
- **WHEN** l'utilisateur tape sur l'action « Plans de lecture » du lecteur biblique
- **THEN** l'application ouvre la liste des plans de lecture

#### Scenario: Accès depuis un CTA de slide
- **WHEN** un slide de la une porte le lien `/reading-plans`
- **THEN** l'application ouvre la liste des plans de lecture
