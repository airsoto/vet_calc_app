# Vet Calc

Initial iOS scaffold for a bilingual veterinary clinical calculator app.

## Technology

- SwiftUI
- iOS 17+
- Xcode 16+
- No external dependencies

## Current scope

The app currently provides the navigation shell, Spanish/English language switching,
and modular specialty screens. Clinical calculators are intentionally not implemented
yet; each specialty has a dedicated destination ready for them.

## Structure

- `App`: application entry point and root navigation
- `Core`: shared theme and reusable UI
- `Features/Specialties`: specialty catalog, cards, and detail screens
- `Resources/Assets.xcassets`: colors and reused specialty artwork

## Adding a calculator

Create a feature folder for the relevant specialty, add the calculator view and model,
then expose it from `SpecialtyDetailView`. Keep formulas and reference ranges isolated
from presentation code so they can be independently reviewed and tested.

## Run

Open `VetCalc.xcodeproj` in Xcode, select an iPhone simulator, and run the `VetCalc`
scheme.

## Visual assets

Specialty illustrations were reused from the owner's existing
[`airsoto/vet`](https://github.com/airsoto/vet) repository under
`iconos/vet_calc_icons`. See `THIRD_PARTY_ASSETS.md` for the file mapping.

