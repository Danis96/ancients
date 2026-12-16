# Project Guide

SwiftUI app. This file is the entry point. Read the linked docs before touching the matching area.

Default rule:
- Do not read every Markdown file in this repo by default.
- Open a referenced file only when the section that references it applies to the task.

## Concise Mode 🪨

Default: **Full**. Compress prose only; keep code, paths, commands, versions, technical accuracy, and critical context intact.

- `caveman lite`: concise, normal grammar, no fluff.
- `caveman`: fragments, dropped articles, no filler.
- `caveman ultra`: maximum compression; bare signal.
- `ignore caveman`: disable compression; detailed prose.
- No greetings, motivation, repetition, sycophantic hedging, or questions unless blocked. Use bullets when useful.
- Explanations: 1–3 sentences; reasoning only when material.
- Security warnings and destructive operations: auto-disable compression; use full clarity.
- Code: show changed files only, prefer diffs, keep production-ready, preserve architecture unless told otherwise.
- `/caveman-commit`: Conventional Commits; subject ≤50 chars; body only when why is not obvious.
- `/caveman-review`: one line per comment: location → problem → fix.

## Plan First

- Before editing files or running commands that change state, present a short plan.
- Read-only inspection is allowed before the plan so it reflects the actual codebase.
- State the intended outcome, affected files or areas, implementation steps, and verification.
- Keep simple plans to 1–3 bullets. Use more detail only when complexity warrants it.
- Mention relevant assumptions, dependencies, and risks when they affect implementation.
- After presenting the plan, stop and wait for the user's explicit confirmation before editing files or running commands that change state.
- The initial task request is not approval of the plan. Do not proceed until the user confirms the presented plan.
- If findings materially change the scope or approach, present an updated plan and wait for the user's explicit confirmation again before making further changes.
- Finish by reporting what changed, verification results, and any remaining blockers.

## Stack

| | |
|---|---|
| Platform | iOS 18+ |
| Language | Swift 6 (language mode 6, strict concurrency: complete) |
| UI | SwiftUI only (UIKit only when there is no SwiftUI alternative, wrapped in `UIViewRepresentable`) |
| Architecture | MVVM with `@Observable` |
| Navigation | One global `AppRouter` |
| Localization | String Catalogs (`.xcstrings`) |
| Dependencies | Swift Package Manager; no third-party package without approval |
| Tests | Swift Testing (`import Testing`) |

## Docs

- [ARCHITECTURE.md](ARCHITECTURE.md): layers, folders, MVVM rules, state & observation, DI, concurrency, errors
- [ROUTING.md](ROUTING.md): `AppRouter`, routes, tabs, sheets, deep links
- [LOCALIZATION.md](LOCALIZATION.md): strings, plurals, formatting, adding a language

## Golden rules

1. Views are dumb: they render state and forward user intent. Logic lives in ViewModels and services.
2. ViewModels are `@MainActor @Observable final class` and get their dependencies through `init`.
3. Navigation goes through `AppRouter` only. No `NavigationLink(destination:)` and no nested `NavigationStack`.
4. Never hard-code user-facing text. Every string goes through `L10n` (see LOCALIZATION.md).
5. No `DispatchQueue`, no completion handlers in new code. Use `async/await`, `.task {}` and actors.
6. Every view has a `#Preview` that runs on mock dependencies.
7. Don't force unwrap (`!`) or `try!` outside tests and previews.

## File Size Limit

- Keep new and modified source-code files at or below 500 lines.
- Count all lines, including blank lines and existing comments, after formatting.
- If a file being modified already exceeds 500 lines, refactor it as part of the task.
- If planned changes would push a file beyond 500 lines, split it before completing the changes.
- Extract cohesive responsibilities into appropriately named files using the project's existing architecture and directory conventions (see ARCHITECTURE.md).
- For SwiftUI, extract subviews into their own `View` structs (in the feature's `Components/` folder when reused or large) instead of growing a view with more helper properties or functions that return views.
- Preserve public behavior and interfaces unless the requested change requires otherwise.
- Update affected imports, callers, and tests, and run the relevant verification after refactoring.
- Do not compress formatting, remove useful whitespace, or create arbitrary fragments merely to meet the limit.
- Do not refactor unrelated oversized files elsewhere in the repository.
- Exclude generated files, `Package.resolved`, vendored code, String Catalogs (`.xcstrings`), asset catalogs, and other machine-managed files. Change their source or generator when necessary.

## Simulator

- Never launch, boot, attach to or run anything on the iOS Simulator (no simulator tools, no `simctl`, no `xcodebuild test`/`run` against a simulator destination). The user runs the app and tests themselves.
- Verify with build only: `xcodebuild build -scheme ancientPlaces -destination 'generic/platform=iOS Simulator'`.
- Report which tests were added or changed so the user can run them.

## Definition of done

- [ ] Builds with zero warnings (Swift 6 strict concurrency)
- [ ] No touched source file is over 500 lines
- [ ] New strings are in `Localizable.xcstrings` with a comment
- [ ] `#Preview` works, including a long-text and dark mode check
- [ ] ViewModel logic has Swift Testing tests
- [ ] Dynamic Type and VoiceOver labels checked on new UI
