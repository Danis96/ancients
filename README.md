# Ancient Places

An iOS app for exploring the ancient world on a map: archaeological sites, the peoples who built them and their religions, placed on a deep-time timeline. Pilgrim mode turns your daily steps into progress along historic routes.

## Features

- **Explore map**: ancient sites with clustered pins, filters, map styles and layers, and search.
- **Through time**: a zoomable deep-time timeline with playback. The map shows what existed in a given year.
- **Place detail**: facts, era, location, Look Around, peoples, comparisons, and the sun path over the site.
- **People and religion detail**: who lived there and what they believed, linked back to their places.
- **Compare**: put two sites side by side, or compare years.
- **Pilgrim**: pick a historic route and a journey length. Steps from HealthKit unlock waypoints and their stories.

## Stack

| | |
|---|---|
| Platform | iOS 18+ |
| Language | Swift 6 (strict concurrency: complete) |
| UI | SwiftUI |
| Architecture | MVVM with `@Observable` ViewModels |
| Navigation | One global `AppRouter` (tabs, stacks, sheets, deep links) |
| Localization | String Catalogs (`.xcstrings`), accessed through `L10n` |
| Dependencies | None (no third-party packages) |
| Tests | Swift Testing |

## Getting started

1. Open `ancientPlaces.xcodeproj` in Xcode.
2. Select the `ancientPlaces` scheme and run.

Build from the command line:

```bash
xcodebuild build -scheme ancientPlaces -destination 'generic/platform=iOS Simulator'
```

Pilgrim mode uses the HealthKit capability (`ancientPlaces/ancientPlaces.entitlements`). Set your own team in Signing & Capabilities to run on a device.

## Deep links

URL scheme: `ancientplaces://`

| URL | Opens |
|---|---|
| `ancientplaces://place/<id>` | Place sheet |
| `ancientplaces://religion/<id>[?people=<id>&place=<id>]` | Religion sheet |
| `ancientplaces://compare/<id>[/<id>]` | Compare Sites with one or two sites |
| `ancientplaces://search` | Search sheet |
| `ancientplaces://pilgrim[/<routeID>]` | Pilgrim tab, optionally a route's primer |

See [ROUTING.md](ROUTING.md) for details.

## Project structure

```
ancientPlaces/
  App/            App entry, RootView, AppDependencies
  Core/           Navigation, DesignSystem, Localization, Astronomy, Pilgrim, Stores, Utilities
  Features/       Map, PlaceDetail, PeopleDetail, ReligionDetail, Search,
                  SiteComparison, YearComparison, SunPath, Pilgrim, Splash
  Models/         Place, People, Religion, PilgrimRoute, DeepTimePeriod, ...
  Services/       Place, people, religion, history, map layer, step and location services
  Persistence/    SwiftData journey storage
  Resources/      Localizable.xcstrings, InfoPlist.xcstrings, assets, outlines
ancientPlacesTests/   Swift Testing suites
Config/           App icon sources, URL types
docs/             Task list, feature plans, content sources
```

## Data

All content is hard-coded for now (`Services/Hardcoded*.swift`) behind service protocols, so a backend can replace it later without touching the features.

## Tests

Tests live in `ancientPlacesTests/` and use Swift Testing (`import Testing`). Run them from Xcode with ⌘U.

## Documentation

- [CLAUDE.md](CLAUDE.md): project rules and definition of done
- [ARCHITECTURE.md](ARCHITECTURE.md): layers, MVVM, state, DI, concurrency, errors
- [ROUTING.md](ROUTING.md): `AppRouter`, routes, tabs, sheets, deep links
- [LOCALIZATION.md](LOCALIZATION.md): strings, plurals, formatting, adding a language
- [docs/TASKS.md](docs/TASKS.md): task list
- [docs/plans/](docs/plans/): feature plans
- [docs/pilgrim-content-sources.md](docs/pilgrim-content-sources.md): Pilgrim content sources
- [Config/AppIcon/README.md](Config/AppIcon/README.md): regenerating the app icon and splash outline
