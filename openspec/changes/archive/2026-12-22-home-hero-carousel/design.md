# Design — home-hero-carousel

## Context

Voir `proposal.md` — Why. État actuel vérifié :

- `GET /slides?lang=fr` renvoie un tableau de slides avec les clés réelles `id`, `title`, `description`, `imageUrl`, `videoUrl`, `cta1Label`, `cta1Link`, `cta2Label`, `cta2Link`, `durationSeconds`, `order`, `isActive`, `translations`.
- `HomeHeroSlideModel` (`content_model.dart`) attend `image`, `video`, `cta1`, `cta2` : les champs image/vidéo/CTA sont donc vides après parsing ; `HomeHeroSlide` (`content_respons.dart`) ne porte pas `order`/`isActive`.
- `HomeRemoteServiceImpl.getSlides` appelle `slides` sans `lang` ; `HomeRepositoryImpl.getSlides` mappe la liste sans filtrage ni tri.
- `HomeHeroBloc` expose `ApiState<List<HomeHeroSlide>>` ; `HomeScreen._buildHero` affiche `slides.first` via `_buildSlideHero`, avec un fallback `_buildStaticHero`, `_heroBackground`, `_HeroVideoPlayOverlay` et `_navigateToHeroCta` (mapping simpliste qui ouvre la vidéo dès que `slide.video` est non vide).

## Goals / Non-Goals

**Goals :**
- Mapper fidèlement la réponse réelle de `GET /slides?lang=fr`, filtrer les slides actives et les trier par `order`.
- Afficher un carrousel auto-défilant dans `_buildHero` avec durée par slide, bouclage, swipe, indicateurs et CTA fonctionnels.
- Garantir la libération du minuteur/contrôleur et le repli sur le hero statique.

**Non-Goals :**
- Refonte des autres sections de l'accueil, création d'un écran « Émissions » (`/shows`), lecture vidéo en fond de slide (le poster + bouton lecture existant est conservé), gestion des traductions EN.

## Decisions

### 1. Mapping du modèle `HomeHeroSlide`
Dans `content_model.dart`, aligner `HomeHeroSlideModel` sur le JSON réel avec `@JsonKey` :
- `@JsonKey(name: 'imageUrl') String? image`, `@JsonKey(name: 'videoUrl') String? video`, `@JsonKey(name: 'cta1Label') String? cta1`, `@JsonKey(name: 'cta2Label') String? cta2` ;
- ajouter `int? order`, `bool? isActive`.

Ajouter à l'entité `HomeHeroSlide` les champs `int order` et `bool isActive` (valeurs par défaut `0`/`true` dans `toDomain` si absents) ; les champs texte restent `getOrEmpty()`. Régénérer freezed/json via `build_runner`.

### 2. Service et repository
- `HomeRemoteServiceImpl.getSlides` appelle `slides?lang=fr`.
- `HomeRepositoryImpl.getSlides` mappe puis filtre `isActive == true` et trie par `order` croissant avant de renvoyer la liste au bloc. Ainsi `HomeHeroBloc` reste inchangé et `_buildHero` reçoit uniquement les slides à afficher.

### 3. Widget `HeroCarousel`
Créer `lib/feature/home/presentation/widget/hero_carousel.dart` (`StatefulWidget`) :
- Props : `List<HomeHeroSlide> slides`, `void Function(HomeHeroSlide slide, String link) onCtaTap`.
- État : `PageController`, `Timer? _autoPlayTimer`, `int _currentIndex`.
- Durée : `final seconds = slide.durationSeconds > 0 ? slide.durationSeconds : 7;` (constante de repli `kHeroDefaultSlideSeconds = 7`).
- Défilement : si `slides.length > 1`, planifie un `Timer(Duration(seconds: seconds), _goNext)` ; `_goNext` calcule `(current + 1) % slides.length`, anime `PageController.animateToPage(...)` ; `onPageChanged` met à jour `_currentIndex` et redémarre le minuteur avec la durée de la nouvelle slide. Si une seule slide, aucun minuteur.
- Interaction : `PageView.builder` (swipe natif) + rangée d'indicateurs (points cliquables appelant `animateToPage` et redémarrant le minuteur). `didUpdateWidget` réinitialise à la slide 0 et redémarre le minuteur si la liste change (comparaison d'identifiants/ordre). `dispose` annule le minuteur et libère le `PageController`.
- Rendu d'une slide : conteneur `height: 0.3.sh` ; si `video` est non vide et que la slide est active, le fond est un `AppVideoPlayer(url: video, autoPlay: true, loop: true, enablePip: false, showControls: false)` (lecture automatique en boucle, sans bouton lecture ni contrôles visibles) ; sinon le fond est l'image/poster (`image` ou fallback asset). Dégradé noir, badge « À LA UNE », titre/description uniquement si non vides, CTA 1/CTA 2 (`_PillButton`) seulement si libellé et lien non vides. Styles proches de l'existant (`_GlassChip`, `_PillButton`, GoogleFonts/screenutil).

### 4. Intégration dans `HomeScreen._buildHero`
- Conserver le `BlocBuilder<HomeHeroBloc, ApiState<List<HomeHeroSlide>>>` et le fallback `_buildStaticHero` (chargement, erreur, liste vide).
- En succès non vide : retourner `HeroCarousel(slides: slides, onCtaTap: (slide, link) => _navigateToHeroCta(context, slide, link))`, dans le même wrapper d'animation. La lecture vidéo est assurée directement dans la slide par `AppVideoPlayer` (autoplay + loop).
- Supprimer `_buildSlideHero`, `_heroBackground` et `_HeroVideoPlayOverlay` devenus inutiles (le fallback statique reste).
- Mettre à jour `_navigateToHeroCta` pour extraire le chemin d'une URL complète ou relative (`Uri.tryParse(link)?.path`), nettoyer les `/`, et mapper :
  - `live` → `LiveSreen(isActive: false)` ;
  - `contents` → `ContentsScreen()` ;
  - `library` → `LibraryScreen()` ;
  - `video` → `VideoPlayerScreen(url: slide.video, title: slide.title)` ;
  - `shows`/inconnu → comportement de repli existant (lecteur vidéo si `slide.video` non vide, sinon rien/alerte), aucun nouvel écran.

### 5. Tests et vérification
- Test service (`MockClient`) : `GET /slides?lang=fr`, parsing complet de la réponse réelle (`imageUrl`, `videoUrl`, `cta1Label`, `cta2Label`, `order`, `isActive`, durée) vers le domaine ; filtrage des inactives et tri par `order`.
- Test widget `HeroCarousel` : rendu de la slide 1, passage automatique à la slide 2 après `durationSeconds`, bouclage, slide unique sans minuteur, tap sur indicateur / swipe, appel des callbacks CTA et vidéo, annulation du minuteur au démontage.
- `flutter pub run build_runner build`, `flutter analyze`, `flutter test` ciblés puis ensemble.

## Risks / Trade-offs

- [Minuteur actif dans les tests widget] → désactiver le minuteur si une seule slide, l'annuler dans `dispose`, et dans les tests pomper la durée puis remplacer l'arbre pour libérer le minuteur.
- [Changement de liste de slides pendant l'animation] → vérifier `mounted`/`hasClients`, réinitialiser l'index et redémarrer le minuteur dans `didUpdateWidget`.
- [Durée absente ou nulle] → repli sur 7 secondes.
- [CTA pointant vers `/shows` sans écran dédié] → conserver le comportement de repli actuel, mapper uniquement les routes existantes (`/live`, `/contents`, `/library`).
- [Traductions EN] → hors périmètre, les libellés FR de `cta1Label`/`cta2Label` sont utilisés.

## Migration Plan

Aucune migration de données. Changement local à la feature `home` ; rollback en restaurant l'ancien modèle/affichage.

## Open Questions

- Aucune question bloquante : le contenu vidéo de fond reste un poster cliquable (pas d'autoplay en arrière-plan), conforme au comportement existant.
