# home-hero

## Purpose

Charge les slides de la page d'accueil depuis l'API et les affiche dans un carrousel auto-défilant dans le hero de `HomeScreen`, fidèle à la première section du site Laparoledevie TV.

## Requirements

### Requirement: Chargement et mapping des slides

L'application SHALL appeler `GET /slides?lang=fr` (public) et mapper chaque slide (`id`, `title`, `description`, `imageUrl`, `videoUrl`, `cta1Label`, `cta2Label`, `cta1Link`, `cta2Link`, `durationSeconds`, `order`, `isActive`), en ne conservant que les slides actives triées par `order`.

#### Scenario: Chargement des slides actives

- **WHEN** l'utilisateur ouvre l'écran d'accueil
- **THEN** l'application appelle `GET /slides?lang=fr` et mappe `imageUrl` vers l'image, `videoUrl` vers la vidéo, `cta1Label`/`cta2Label` vers les libellés des CTA
- **AND** seules les slides avec `isActive: true` sont affichées, triées par `order` croissant

#### Scenario: Slide sans description ou sans titre

- **WHEN** une slide retournée a un `title` ou `description` vide ou nul
- **THEN** le mapping conserve les autres champs (image, vidéo, CTA, durée) sans erreur et le rendu masque simplement les textes vides

#### Scenario: Échec ou liste vide

- **WHEN** `GET /slides` échoue ou retourne une liste vide (ou aucune slide active)
- **THEN** le hero affiche le design statique de repli sans bloquer le reste de l'accueil

### Requirement: Carrousel auto-défilant dans le hero

Le hero de `HomeScreen` SHALL afficher les slides actives dans un carrousel qui défile automatiquement vers la slide suivante après la durée `durationSeconds` de la slide courante (valeur de repli si absente ou invalide), avec bouclage.

#### Scenario: Défilement automatique

- **WHEN** plusieurs slides actives sont disponibles et que la durée de la slide courante est écoulée
- **THEN** le carrousel passe automatiquement à la slide suivante
- **AND** après la dernière slide, il revient à la première

#### Scenario: Slide unique

- **WHEN** une seule slide active est disponible
- **THEN** le carrousel l'affiche sans planifier de défilement automatique

#### Scenario: Interaction manuelle

- **WHEN** l'utilisateur glisse horizontalement ou tape sur un indicateur de position
- **THEN** le carrousel affiche la slide choisie et le minuteur de défilement automatique repart pour la durée de cette slide

### Requirement: Contenu et actions d'une slide

Chaque slide du carrousel SHALL afficher son fond (image fixe ou vidéo), son titre/description lorsqu'ils sont renseignés et ses CTA (`cta1Label`/`cta1Link`, `cta2Label`/`cta2Link`) disposés horizontalement lorsqu'ils sont renseignés.

#### Scenario: Slide avec vidéo

- **WHEN** une slide active comporte une `videoUrl`
- **THEN** la vidéo est lue automatiquement dans le hero, en boucle, sans bouton lecture ni contrôles de lecture/avance/retour visibles, avec les textes et CTA superposés
- **AND** une slide vidéo non active affiche son poster en attendant de devenir la slide courante

#### Scenario: CTA vers une route interne du site

- **WHEN** l'utilisateur tape sur un CTA dont le lien correspond à `/live`, `/contents`, `/library` ou `/shows`
- **THEN** l'application ouvre l'écran correspondant (`LiveSreen`, `ContentsScreen`, `LibraryScreen` ou `EmissionsScreen`)

#### Scenario: Indicateurs de position

- **WHEN** plusieurs slides sont affichées
- **THEN** des indicateurs visualisent la slide courante et permettent de naviguer entre les slides

### Requirement: Cycle de vie du carrousel

Le carrousel SHALL libérer son minuteur et son contrôleur de page au démontage de l'écran, et se réinitialiser lorsque la liste des slides change.

#### Scenario: Démonter l'accueil

- **WHEN** l'utilisateur quitte l'écran d'accueil
- **THEN** le minuteur de défilement automatique et le contrôleur du carrousel sont annulés/libérés

#### Scenario: Mise à jour des slides

- **WHEN** le bloc fournit une nouvelle liste de slides
- **THEN** le carrousel revient à la première slide et redémarre le minuteur avec la durée de cette slide
