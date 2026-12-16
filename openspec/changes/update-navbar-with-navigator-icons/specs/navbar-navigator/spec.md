## Purpose

Barre de navigation inférieure utilisant les icônes SVG du dossier `assets/images/navigator/` avec les couleurs de base de l'application conservées.

## ADDED Requirements

### Requirement: Bottom navigation bar uses navigator SVG icons

The bottom navigation bar SHALL display the three destinations using SVG icons from `assets/images/navigator/` instead of Material default icons: `icon_home-13.svg` for Home, `icon_live_streaming.svg` for En direct, and `icon_user.svg` for Compte.

#### Scenario: Home tab shows icon_home-13

- **WHEN** the app displays the bottom navigation bar
- **THEN** the Home tab icon is rendered from `assets/images/navigator/icon_home-13.svg`

#### Scenario: Live tab shows icon_live_streaming

- **WHEN** the app displays the bottom navigation bar
- **THEN** the En direct tab icon is rendered from `assets/images/navigator/icon_live_streaming.svg`

#### Scenario: Account tab shows icon_user

- **WHEN** the app displays the bottom navigation bar
- **THEN** the Compte tab icon is rendered from `assets/images/navigator/icon_user.svg`

### Requirement: Base colors are preserved

The bottom navigation bar SHALL keep the application's base colors: selected item in `MyColors.primaryOrange`, unselected items in `palette.muted`, and background in `palette.canvas`.

#### Scenario: Selected tab is orange

- **WHEN** a tab is active
- **THEN** its icon and label are rendered in `MyColors.primaryOrange`

#### Scenario: Unselected tabs are muted

- **WHEN** a tab is inactive
- **THEN** its icon and label are rendered in `palette.muted`

### Requirement: Conditional back arrow on pushed routes

When a page is pushed (for example opening `LiveSreen` from `ViewMoreScreen`), the navigation SHALL show the back arrow icon (`icon_arrow_left_.svg`) so the user can return.

#### Scenario: Back arrow shown when a route can pop

- **WHEN** a page is pushed and `Navigator.canPop(context)` is true
- **THEN** the back arrow icon `icon_arrow_left_.svg` is displayed
