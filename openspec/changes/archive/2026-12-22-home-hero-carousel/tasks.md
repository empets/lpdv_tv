# Tasks — home-hero-carousel

## 1. Modèle, service et repository des slides

- [x] 1.1 Aligner `HomeHeroSlideModel` (`lib/feature/home/data/models/content_model.dart`) sur la réponse réelle avec `@JsonKey` (`imageUrl` → `image`, `videoUrl` → `video`, `cta1Label` → `cta1`, `cta2Label` → `cta2`) et ajouter `order`/`isActive` ; ajouter `order` et `isActive` à l'entité `HomeHeroSlide` (`content_respons.dart`), puis régénérer avec `flutter pub run build_runner build`
- [x] 1.2 Mettre à jour `HomeRemoteServiceImpl.getSlides` pour appeler `slides?lang=fr` et `HomeRepositoryImpl.getSlides` pour filtrer les slides `isActive` et les trier par `order` croissant, puis vérifier la compilation avec `flutter analyze`
- [x] 1.3 Ajouter `test/feature/home/home_remote_service_test.dart` (ou compléter dans `test/feature/home/`) vérifiant l'URL `GET /slides?lang=fr`, le mapping complet de la réponse réelle (image, vidéo, CTA, durée, order, isActive) et le filtrage/tri des slides actives, puis exécuter avec `flutter test test/feature/home`

## 2. Widget carrousel auto-défilant

- [x] 2.1 Créer `lib/feature/home/presentation/widget/hero_carousel.dart` : `HeroCarousel({slides, onCtaTap, onVideoTap})` avec `PageView.builder`, `PageController`, minuteur auto-avançant selon `durationSeconds` (repli 7 s), bouclage, désactivation du minuteur si une seule slide, `didUpdateWidget` pour réinitialiser sur changement de liste et `dispose` annulant minuteur/contrôleur
- [x] 2.2 Implémenter le rendu d'une slide (fond image ou poster vidéo + bouton lecture cliquable, badge « À la une », titre/description masqués si vides, CTA 1/2 cliquables) et les indicateurs de position cliquables / swipe avec redémarrage du minuteur
- [x] 2.3 Ajouter `test/feature/home/hero_carousel_test.dart` vérifiant l'affichage de la première slide, le passage automatique après `durationSeconds`, le bouclage, l'absence de minuteur avec une seule slide, le tap sur indicateur, les callbacks CTA/vidéo et l'absence de minuteur résiduel après démontage, puis exécuter avec `flutter test test/feature/home`

## 3. Intégration dans `HomeScreen._buildHero`

- [x] 3.1 Remplacer dans `_buildHero` l'affichage de `slides.first` par `HeroCarousel` (slides actives/ordonnées du `HomeHeroBloc`), brancher `onCtaTap` et `onVideoTap` (ouverture de `VideoPlayerScreen`), supprimer `_buildSlideHero`/`_heroBackground`/`_HeroVideoPlayOverlay` devenus inutiles et conserver `_buildStaticHero` en repli, puis vérifier avec `flutter analyze`
- [x] 3.2 Mettre à jour `_navigateToHeroCta` pour parser les URLs complètes/relatives et mapper `/live` → `LiveSreen`, `/contents` → `ContentsScreen`, `/library` → `LibraryScreen`, `/video` → `VideoPlayerScreen`, avec repli existant pour les autres chemins, puis vérifier avec `flutter analyze`

## 4. Vérification finale

- [x] 4.1 Exécuter `flutter test test/feature/home test/feature/contents test/feature/live test/feature/favorites test/feature/intervenants test/feature/library` et corriger toute régression
- [x] 4.2 Exécuter `flutter analyze` sur l'ensemble du projet et corriger toute erreur introduite

## Workflow follow-up

- Archiver le changement après validation des exigences de revue du projet.
- Vérifier le résultat archivé.
