# Spec — home-hero-lapardevie-slides-api

Capability path (relative to `specs/`): `home-hero-lapardevie-slides-api`

## Requirement

When the user opens the home screen, the hero banner section (`_buildHero(context)`) must render hero slide data fetched from the LPDV mobile API instead of a static placeholder image and hard-coded text.

## Delta behavior (what the system must do)

1. **Fetch hero slides.** The app must call `GET https://api.laparoledevie.tv/api/v1/slides` to retrieve the hero slide list. This is the same endpoint used by https://www.laparoledevie.tv/home for its hero banner.
2. **Render the first slide.** `_buildHero(context)` must render the first slide's image (or video if present), title, description, and two CTAs:
   - CTA 1 label/link → "Découvrir nos émissions" → `/shows` (Émissions).
   - CTA 2 label/link → "Parcourir notre bibliothèque" → `/library` (Librairie).
3. **Fallback.** If the API fails or returns no slides, fall back to the existing static hero design (placeholder image + "L'Évangile au cœur de chaque foyer" text + Regarder/Découvrir buttons) so the screen never shows a blank hero.
4. **Loading state.** While loading, show the existing skeleton/shimmer behavior consistent with other home sections.
5. **No other section changes.** `_buildLiveTeaser`, `_buildPopularSection`, `_buildFeaturedSection`, `_buildShowsSection`, `_buildEventsSection`, `_buildPrayerCard` remain unchanged.

## Acceptance criteria

- `GET /slides` is invoked on home screen initialization.
- The hero banner displays the first slide's title/description and both CTAs when the API succeeds.
- On API failure or empty response, the hero falls back to the static design.
- Existing sections and navigation behavior are preserved.
