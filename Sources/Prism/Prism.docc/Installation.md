# Installation

Add Prism with Swift Package Manager.

@Metadata {
    @TitleHeading("Get started")
}

## Requirements

- Xcode 26 or later
- iOS 26 or later

## Add the package

In Xcode choose File, Add Package Dependencies, and enter the repository URL. In a `Package.swift`:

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

## Run the example app

```bash
git clone https://github.com/dlboselli/Prism.git
```

```bash
open Prism/Example/PrismExample.xcodeproj
```

Select the PrismExample scheme and run. There is no configuration step: no API keys and no build scripts. The map uses MapKit and requests no location permission.
