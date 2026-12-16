# Localization

Goal: set up once, so adding a language later only means translating, with no code changes.

## Setup

| | |
|---|---|
| Source of strings | `Resources/Localizable.xcstrings` (String Catalog) |
| Info.plist strings | `Resources/InfoPlist.xcstrings` (permission texts, app name) |
| Development language | English (`en`) |
| Access in code | `L10n` namespace with `LocalizedStringResource` |
| Language selection | System per-app language (Settings → App → Language). No custom switcher in the app |

Build setting: **Use Compiler to Extract Swift Strings = Yes**. Xcode then adds every string it finds to the catalog on each build.

## Keys: semantic, with default value

Keys follow the `feature.screen.element` pattern. The English text goes in `defaultValue`, and the `comment` tells translators the context.

```swift
// Core/Localization/L10n.swift
import Foundation

enum L10n {
    enum Common {
        static let ok = LocalizedStringResource("common.ok", defaultValue: "OK", comment: "Generic confirm button")
        static let cancel = LocalizedStringResource("common.cancel", defaultValue: "Cancel", comment: "Generic cancel button")
        static let retry = LocalizedStringResource("common.retry", defaultValue: "Try again", comment: "Retry after an error")
        static let settings = LocalizedStringResource("common.settings", defaultValue: "Settings", comment: "Settings screen title / button")
    }

    enum Tab {
        static let home = LocalizedStringResource("tab.home", defaultValue: "Home", comment: "Tab bar item")
        static let search = LocalizedStringResource("tab.search", defaultValue: "Search", comment: "Tab bar item")
        static let profile = LocalizedStringResource("tab.profile", defaultValue: "Profile", comment: "Tab bar item")
    }

    enum Home {
        static let title = LocalizedStringResource("home.title", defaultValue: "Home", comment: "Home screen navigation title")

        static func itemsCount(_ count: Int) -> LocalizedStringResource {
            LocalizedStringResource("home.items.count", defaultValue: "\(count) items", comment: "Number of items in the list")
        }
    }

    enum Error {
        static let network = LocalizedStringResource("error.network", defaultValue: "No internet connection.", comment: "Shown when the request fails offline")
        static let generic = LocalizedStringResource("error.generic", defaultValue: "Something went wrong.", comment: "Fallback error message")
    }
}
```

Usage:

```swift
Text(L10n.Home.title)
Text(L10n.Home.itemsCount(items.count))
Button(L10n.Common.retry) { ... }        // or Button { } label: { Text(L10n.Common.retry) }
.navigationTitle(Text(L10n.Home.title))
let message = String(localized: L10n.Error.network)   // when a plain String is needed
```

Why this approach:
- Keys don't change when the English text is edited, so translations don't get lost
- One file shows every string in the app
- `LocalizedStringResource` resolves lazily in the current locale, which works in Views, ViewModels and `AppError`

> Xcode 26+ can also generate Swift symbols directly from the String Catalog. Worth evaluating later as a replacement for the hand-written `L10n`. Keys and catalog stay the same.

## Plurals

In the catalog, right-click the key → **Vary by Plural**. Fill in the categories each language needs:

| Language | Categories |
|---|---|
| English | one, other |
| Bosnian / Croatian / Serbian | one, few, other (1 stavka, 2 stavke, 5 stavki) |
| German | one, other |

The code doesn't change: `L10n.Home.itemsCount(count)` picks the right form automatically.

## Formatting: never by hand

```swift
Text(date, format: .dateTime.day().month(.wide).year())
Text(price, format: .currency(code: "BAM"))
Text(distance, format: .measurement(width: .abbreviated))
Text(ratio, format: .percent)
Text(names, format: .list(type: .and))
```

- ❌ `DateFormatter` with a hard-coded `dateFormat`, or string concatenation such as `"\(count) " + "items"`
- ✅ `FormatStyle` APIs, which follow the user's locale and region

## Rules

- No hard-coded user-facing text. Everything goes through `L10n`
- ⚠️ `Text("literal")` is localized, but `Text(someStringVariable)` is NOT. Dynamic strings must be `LocalizedStringResource` or already-localized `String`
- Never build sentences from pieces. Use one key with interpolation, because word order differs between languages
- Every key has a `comment`
- Layout: `leading`/`trailing` (never `left`/`right`), no fixed widths on text, and allow wrapping, since German is ~30% longer
- Server data (product names etc.) is not localized in the app. If needed, send `Locale.current.language` in the request header

## Language selection

The app follows the system and the per-app language setting. Once the app supports 2+ languages, iOS automatically shows **Settings → [App] → Language**. A shortcut in the app's settings screen:

```swift
Button(L10n.Settings.language) {
    if let url = URL(string: UIApplication.openSettingsURLString) {
        UIApplication.shared.open(url)
    }
}
```

## Testing

- Previews: `.environment(\.locale, Locale(identifier: "bs"))`
- Scheme → Run → Options → App Language:
  - **Double-Length Pseudolanguage**: finds truncated text
  - **Right-to-Left Pseudolanguage**: checks layout mirroring
  - **Accented Pseudolanguage**: finds hard-coded (untranslated) strings
- Check the catalog for `Stale` and `Needs Review` states before every release

## Adding a new language (checklist)

1. Project → Info → Localizations → **+** → choose the language
2. Xcode adds the language column to `Localizable.xcstrings` and `InfoPlist.xcstrings`
3. Translate (in Xcode, or **Product → Export Localizations…** → `.xcloc` for a translator → Import)
4. Fill in the plural categories for that language
5. Run the app in that language and check for truncation and formatting
6. No code changes are needed. If you needed one, something above was done wrong

## Planned languages

- `en`: development language
- `bs`: first translation (when it's time)
- others: as needed
