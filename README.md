# Kipu 💳

Native iOS wallet demo — built to showcase the **modern Apple stack** end to
end: SwiftUI, SwiftData, Face ID, Swift Charts. No UIKit, no backend, no
third-party dependencies. Zero.

![Demo](docs/demo.gif)

## What it does

- **Face ID lock** on launch (LocalAuthentication, passcode fallback)
- Account cards with balances, movement history per account
- **Transfers between accounts** — balances animate with rolling digits
  (`.contentTransition(.numericText())`)
- Spending breakdown donut, drawn with **Swift Charts**
- Demo bank seeded on first launch; everything persists with **SwiftData**

## Decisions worth reading

- **`Decimal` for money, never `Double`** — floating point has no place in a
  ledger.
- **Enum-backed categories stored as raw strings** — SwiftData keeps simple
  types, the API surface keeps type safety.
- **`.deviceOwnerAuthentication` over biometrics-only** — Face ID with system
  passcode fallback: the demo never locks anyone out.
- **Fixed color per spending category** — identity never depends on ranking;
  if Ocio overtakes Salud tomorrow, both keep their color.
- **100% dependency-free**: the entire app is Apple frameworks. The
  `Package.resolved` doesn't exist because there's nothing to resolve.

## Stack

Swift · SwiftUI · SwiftData · Swift Charts · LocalAuthentication · iOS 17+

## Run it

Open `Kipu.xcodeproj` in Xcode 16+, pick a simulator, **⌘R**.
For Face ID in the simulator: Features → Face ID → Enrolled, then Matching Face.

---

Built by [Luis Alberto De La Torre](https://luisdelatorre.dev) — Senior
Full-Stack & Mobile developer · [more projects](https://luisdelatorre.dev/proyectos)
