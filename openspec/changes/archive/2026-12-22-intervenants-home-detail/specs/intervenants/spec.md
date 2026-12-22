# Spec Delta

## Purpose

Permet à l'utilisateur de découvrir les intervenants de Laparoledevie TV depuis l'accueil, d'ouvrir la fiche détaillée d'un intervenant et de consulter ses contenus.

## ADDED Requirements

### Requirement: Section « Nos intervenants » sur l'accueil
L'application SHALL appeler `GET /intervenants` avec `lang=fr` et afficher une section « Nos intervenants » sur l'écran d'accueil présentant chaque intervenant sous forme de carte (photo, nom, titre ou rôle).

#### Scenario: Affichage de la liste des intervenants
- **WHEN** l'utilisateur ouvre l'écran d'accueil
- **THEN** l'application appelle `GET /intervenants?lang=fr` (public, sans authentification requise)
- **AND** la section « Nos intervenants » affiche les cartes avec photo, nom et titre/rôle de chaque intervenant

#### Scenario: Liste vide ou échec de chargement
- **WHEN** `GET /intervenants` échoue (erreur réseau ou API) ou retourne une liste vide
- **THEN** la section n'empêche pas l'affichage des autres sections de l'accueil et affiche un état discret (masquée ou message)

#### Scenario: Ouverture de la fiche d'un intervenant
- **WHEN** l'utilisateur tape sur la carte d'un intervenant
- **THEN** l'application ouvre l'écran de détail de cet intervenant

### Requirement: Fiche détaillée d'un intervenant
L'application SHALL appeler `GET /intervenants/{idOrSlug}` avec `lang=fr` et afficher la fiche complète : nom, titre, rôles (`orateur`/`animateur`), biographie, photo/couverture, église de rattachement et coordonnées/réseaux sociaux lorsqu'ils sont renseignés.

#### Scenario: Affichage de la fiche complète
- **WHEN** l'utilisateur ouvre la fiche d'un intervenant identifié par son `id` ou son `slug`
- **THEN** l'application appelle `GET /intervenants/{idOrSlug}?lang=fr` et affiche son nom, son titre, ses rôles, sa biographie et ses médias
- **AND** si l'objet `church` est présent, l'application affiche l'église de rattachement (nom, ville/pays, adresse, photo)
- **AND** les liens de réseaux sociaux ou coordonnées présents sont affichés ou ouverts

#### Scenario: Chargement de la fiche
- **WHEN** la requête de détail est en cours
- **THEN** l'application affiche un indicateur de chargement sans bloquer le retour

#### Scenario: Intervenant introuvable ou erreur
- **WHEN** `GET /intervenants/{idOrSlug}` retourne HTTP 404 ou échoue
- **THEN** l'application affiche un message d'erreur explicite avec la possibilité de revenir à l'écran précédent

### Requirement: Contenus d'un intervenant
L'application SHALL appeler `GET /contents?intervenantId=<id>&lang=fr` sur la fiche d'un intervenant et afficher la liste de ses contenus.

#### Scenario: Affichage des contenus de l'intervenant
- **WHEN** la fiche d'un intervenant est chargée
- **THEN** l'application appelle `GET /contents?intervenantId=<id>&lang=fr` et affiche les contenus retournés (titre, type, vignette)

#### Scenario: Aucun contenu
- **WHEN** `GET /contents?intervenantId=<id>` retourne une liste vide
- **THEN** l'application n'affiche pas de liste ou affiche une mention d'absence de contenu

#### Scenario: Sélection d'un contenu de l'intervenant
- **WHEN** l'utilisateur tape sur un contenu de la liste
- **THEN** l'application ouvre l'écran de détail de contenu existant pour ce contenu
