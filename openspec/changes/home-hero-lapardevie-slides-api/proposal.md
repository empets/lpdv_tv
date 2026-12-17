# Proposal — home-hero-lapardevie-slides-api

## What

Replace the hero banner (`Le canal de vie`) in `HomeScreen._buildHero(context)` — which currently shows a static placeholder image (`assets.images.iconHome.image1`) with hard-coded text — with dynamic hero slide data fetched from the LPDV mobile API. The relevant API call is `GET https://api.laparoledevie.tv/api/v1/slides` (already reachable from the app's production environment), which returns the slide image/video, title, description, and the two CTAs "Découvrir nos émissions" → `/shows` and "Parcourir notre bibliothèque" → `/library`.

## Why

The app's home hero does not reflect the live site content. The website's hero banner drives its content from `/slides`, so the Flutter app should too, keeping the home screen in sync with https://www.laparoledevie.tv/home.

## Scope

- Add a `HomeHeroSlide` entity (image, video, title, description, cta1, cta2, ctaLink1, ctaLink2, durationSeconds).
- Add/use a `GetHomeHeroSlidesUsecase` + repository fetching `/slides`.
- Add a `HomeHeroBloc` (or reuse existing pattern) to load slides and expose `ApiState`.
- Update `_buildHero(context)` to render the first hero slide (image/video background, title, description, two CTA buttons) with fallback to the current static design on error/empty.
- Keep existing sections (`_buildLiveTeaser`, `_buildPopularSection`, etc.) untouched.

## Assumptions (minor)

- `/slides` returns JSON matching the website payload (`slides:[{id,title,description,image,video,cta1,cta2,ctaLink1,ctaLink2,durationSeconds}]`).
- The app already has an API client/dio base pointing at `https://api.laparoledevie.tv/api/v1` (production env) — no new base URL needed.
- Only the first slide is rendered on the home hero (the live carousel behavior is out of scope).

## Non-goals

- Carousel autoplay/navigation across multiple slides.
- Authentication or user-specific hero content.
- Changes to any other section of the home screen.
