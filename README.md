# Prism

Prism is a SwiftUI design system. It ships as a Swift package with a complete token layer and 35 components. An example app shows every one of them in a gallery and uses them in a small social app: a home feed, a map, an activity feed, and a profile.

| Home | Explore | Components |
|---|---|---|
| <img src="docs/home-light.png" alt="Home" width="250"> | <img src="docs/explore-map.png" alt="Explore" width="250"> | <img src="docs/components-gallery.png" alt="Components gallery" width="250"> |

## What's inside

**Foundations.** Semantic, appearance-aware tokens for color, typography, spacing, corner radius, icon size, elevation, and motion. Colors are built as raw scales with a semantic layer on top, so light and dark mode come for free. Typography is anchored to the system text styles and scales with Dynamic Type.

**Components.** 35 `PDS` components, from primitives (buttons, chips, badges, avatars, text fields) through composites (post cards, notification cells, profile headers, maps, bottom sheets, toasts, skeletons). Each ships with VoiceOver labels and traits, both appearances, and an entry in the gallery showing its variants and states.

**The example app.** Run it and tap the cube button in the top right. Every token and component is showcased there, with an appearance switcher for checking light and dark. Prototype Settings holds AppStorage-backed toggles for customizing individual views.

## Requirements

- Xcode 26 or later
- iOS 18.5 or later

## Installation

Add Prism with Swift Package Manager. In Xcode choose File, Add Package Dependencies, and enter the repository URL. In a `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/dlboselli/Prism.git", from: "1.0.0")
]
```

Then import it:

```swift
import Prism
import SwiftUI

struct SaveBar: View {
    var body: some View {
        Button("Save") { }
            .pdsButton(size: .large, width: .fullWidth)
            .padding(Spacing.pagePadding)
            .background(Colors.backgroundSurface)
    }
}
```

The package has no dependencies. The Inter font files ship inside it and register themselves the first time a typography style is used.

## Running the example app

```bash
git clone https://github.com/dlboselli/Prism.git
```

```bash
open Prism/Example/PrismExample.xcodeproj
```

Select the PrismExample scheme and run. There is no configuration step: no API keys and no build scripts. The map uses MapKit and requests no location permission.

## Documentation

Every component has a reference page covering its API, variants, states, accessibility behavior, and the tokens it uses. Known gaps are stated on the page.

Read them at [dlboselli.github.io/Prism](https://dlboselli.github.io/Prism/documentation/prism/), or in Xcode by choosing Product, Build Documentation.

## Tests

Each component has a snapshot test that renders it in light and dark and compares the result with a reference image in `Tests/PrismTests/__Snapshots__`. PDSMap and PDSPlaceCard are the exceptions, because they draw live map tiles.

```bash
xcodebuild test -scheme Prism -destination 'platform=iOS Simulator,name=iPhone 17 Pro'
```

GitHub Actions runs the tests and builds the example app on every push to main and every pull request.

## Project structure

```
Package.swift
Sources/Prism/
├── Tokens/        Colors, Typography, Spacing, Shape, Shadow, Motion
├── Components/    PDS component library
├── Resources/     Inter font files
└── Prism.docc/    Package documentation
Tests/PrismTests/  Snapshot tests and reference images
Example/
├── PrismExample.xcodeproj
└── PrismExample/  App screens, the component gallery, and sample content
```

## Fonts

Prism uses the [Inter](https://github.com/rsms/inter) typeface, licensed under the SIL Open Font License 1.1. The license text is included at `Sources/Prism/Resources/Fonts/OFL.txt`.

## License

MIT. See [LICENSE](LICENSE).
