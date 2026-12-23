# Spec Delta

## Purpose

Fournit la lecture de la Bible dans l'application : choix de la traduction, navigation par livres et chapitres, affichage des versets, verset du jour et accès depuis l'accueil.

## ADDED Requirements

### Requirement: Chargement et sélection de la traduction
L'application SHALL charger les traductions disponibles via `GET /bible/translations` à l'ouverture du lecteur et sélectionner par défaut la traduction marquée `isDefault`, sinon la première de la liste.

#### Scenario: Chargement initial des traductions
- **WHEN** l'utilisateur ouvre le lecteur biblique
- **THEN** l'application appelle `GET /bible/translations`, sélectionne la traduction par défaut et charge les livres avec son code

#### Scenario: Changement de traduction
- **WHEN** l'utilisateur sélectionne une autre traduction
- **THEN** l'application transmet le nouveau code `translation` aux appels de livres, chapitres et versets et affiche le texte dans cette traduction

#### Scenario: Échec du chargement des traductions
- **WHEN** `GET /bible/translations` échoue ou retourne une liste vide
- **THEN** l'application affiche un état d'erreur avec une action Réessayer sans bloquer la navigation

### Requirement: Catalogue des livres bibliques
L'application SHALL charger les livres via `GET /bible/books` avec `translation` et `lang=fr`, et les afficher regroupés par testament (`AT` et `NT`) en utilisant le nom du livre avec repli sur son code.

#### Scenario: Affichage des livres groupés par testament
- **WHEN** `GET /bible/books` retourne les livres
- **THEN** l'application affiche les livres de l'Ancien Testament et du Nouveau Testament avec leur nom et permet d'en sélectionner un

#### Scenario: Catalogue vide ou échec réseau
- **WHEN** `GET /bible/books` retourne une liste vide ou échoue
- **THEN** l'application affiche un état vide ou d'erreur avec possibilité de réessayer

### Requirement: Choix du chapitre
L'application SHALL charger les chapitres d'un livre via `GET /bible/{book}/chapters` avec `translation` et afficher les chapitres disponibles par leur numéro.

#### Scenario: Ouverture d'un livre
- **WHEN** l'utilisateur sélectionne un livre
- **THEN** l'application appelle `GET /bible/{book}/chapters` et affiche le nombre de chapitres du livre

#### Scenario: Échec du chargement des chapitres
- **WHEN** `GET /bible/{book}/chapters` échoue
- **THEN** l'application affiche un message d'erreur avec une action Réessayer

### Requirement: Lecture des versets et navigation entre chapitres
L'application SHALL charger le contenu d'un chapitre via `GET /bible/{book}/{chapter}` avec `translation`, afficher chaque verset avec son numéro et son texte, et permettre de passer au chapitre précédent ou suivant parmi les chapitres du livre.

#### Scenario: Affichage d'un chapitre
- **WHEN** l'utilisateur sélectionne un chapitre
- **THEN** l'application appelle `GET /bible/{book}/{chapter}` et affiche les versets numérotés avec leur texte

#### Scenario: Navigation vers le chapitre suivant ou précédent
- **WHEN** l'utilisateur tape sur le chapitre suivant ou précédent et que ce chapitre existe
- **THEN** l'application charge et affiche ce chapitre sans revenir à la liste des livres

#### Scenario: Chapitre sans verset ou erreur réseau
- **WHEN** `GET /bible/{book}/{chapter}` échoue ou retourne une liste vide
- **THEN** l'application affiche un état d'erreur ou vide explicite avec une action Réessayer ou Retour

### Requirement: Verset du jour
L'application SHALL charger le verset du jour via `GET /bible/verse-of-the-day` avec `translation` et `lang=fr` et l'afficher sur l'écran d'accueil avec sa référence et son texte ; en cas d'échec, la carte est masquée sans bloquer l'accueil.

#### Scenario: Affichage du verset du jour sur l'accueil
- **WHEN** `GET /bible/verse-of-the-day` retourne un verset
- **THEN** l'accueil affiche une section « Verset du jour » contenant la référence (livre, chapitre, verset) et le texte

#### Scenario: Échec du verset du jour
- **WHEN** `GET /bible/verse-of-the-day` échoue ou renvoie une réponse invalide
- **THEN** la section « Verset du jour » est masquée et l'accueil reste utilisable

#### Scenario: Accès au lecteur depuis le verset du jour
- **WHEN** l'utilisateur tape sur l'action « Lire la Bible » de la section « Verset du jour »
- **THEN** l'application ouvre le lecteur biblique

### Requirement: Points d'entrée depuis l'accueil
L'application SHALL ouvrir le lecteur biblique lorsque le CTA d'un slide de la une cible `/bible` et ouvrir la liste des plans de lecture lorsqu'il cible `/reading-plans`.

#### Scenario: CTA de slide vers la Bible
- **WHEN** un slide de la une porte le lien `/bible`
- **THEN** l'application ouvre le lecteur biblique

#### Scenario: CTA de slide vers les plans de lecture
- **WHEN** un slide de la une porte le lien `/reading-plans`
- **THEN** l'application ouvre la liste des plans de lecture
