# Calendar Day Screen (SwiftUI)

Production-style implementation of the iOS calendar day view test task using SwiftUI (iOS 17+).

## What Is Implemented

- Dark-mode calendar day screen.
- 7 required states, switchable via day strip mock mapping.
- Timeline with hour grid, appointment placement by start/duration.
- Overlap layout for concurrent appointments.
- Current time indicator (`11:30am` fixed for deterministic review).
- Empty/day-off/error/loading UI states.
- Loading shimmer and state transitions.
- Centralized design tokens (`colors`, `typography`, `spacing`, `radii`, `shadows`).

## State Matrix

| Day | Scene state |
| --- | --- |
| 13 | `today` |
| 14 | `todayEmpty` |
| 15 | `loading` |
| 16 | `error` |
| 17 | `todayDayOff` |
| 18 | `futureDayOff` |
| 19 | `futureEmpty` |

Source: `Modules/CalendarDay/Provider/MockCalendarDayProvider.swift`.

## Tech Stack

- Swift 6.2
- SwiftUI + Observation (`@Observable`, `@Bindable`)
- iOS deployment target: 17.0
- Xcode project generated via XcodeGen (`project.yml`)

## Run Locally (Xcode)

1. Open `Calendar.xcodeproj`.
2. Select scheme `Calendar`.
3. Choose an iPhone simulator.
4. Press Run.

## Build From Terminal

```bash
xcodebuild -project Calendar.xcodeproj -scheme Calendar -configuration Debug -sdk iphonesimulator build
```

## Project Structure

```text
App/                # entry point, plist, resources/assets
Core/DesignSystem/  # tokens and shared visual primitives
Modules/CalendarDay/
  Contracts/        # feature state contracts
  Model/            # timeline and appointment domain models/layout
  Provider/         # mock data and state mapping
  Presenter/        # state transitions and actions
  View/             # screens, sections, components, overlays
project.yml         # XcodeGen source of truth
```

## Regenerate Xcode Project

```bash
xcodegen generate
```

## Notes

- This repository intentionally excludes internal planning/design docs and local QA artifacts from git via `.gitignore`.
- No network layer is used, all scenarios are driven by mock data for deterministic QA.
