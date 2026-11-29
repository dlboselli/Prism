# Map

A MapKit map with a rounded frame and accent colored markers.

@Metadata {
    @TitleHeading("Maps")
}

## Overview

@TabNavigator {
    @Tab("Usage") {
        ```swift
        let markers = [
            PDSMapMarker(id: "ferry", title: "Ferry Building", latitude: 37.7955, longitude: -122.3937),
            PDSMapMarker(id: "coit", title: "Coit Tower", latitude: 37.8024, longitude: -122.4058)
        ]

        PDSMap(markers: markers)
            .frame(height: 260)
        ```
    }

    @Tab("Install") {
        ```swift
        dependencies: [
            .package(url: "https://github.com/dlboselli/Prism.git", from: "1.0.0")
        ]
        ```
    }
}

``PDSMap`` wraps the SwiftUI `Map` view. It clips the map to a corner radius, tints its markers with `Colors.accent`, and can bind the selected marker. It does not show or request the user's location, so it needs no location permission.

The map has no height of its own. Give it a frame, or let it fill the screen:

```swift
PDSMap(span: 0.09, markers: markers, cornerRadius: CornerRadius.square)
    .ignoresSafeArea()
```

## API

### PDSMap

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `latitude` | `Double` | `37.7749` | Latitude of the starting center |
| `longitude` | `Double` | `-122.4194` | Longitude of the starting center |
| `span` | `Double` | `0.05` | Starting zoom, in degrees of latitude and longitude |
| `markers` | `[PDSMapMarker]` | `[]` | The pins to show |
| `interactionModes` | `MapInteractionModes` | `.all` | Which gestures are allowed. Pass `[]` for a static map |
| `cornerRadius` | `CGFloat` | `CornerRadius.media` | The radius the map is clipped to |
| `selection` | `Binding<String?>?` | `nil` | The `id` of the selected marker. Markers are selectable only when this is set |

The center and span set the camera once, when the view is created. Changing them later does not move the map. The default center is San Francisco.

### PDSMapMarker

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `id` | `String` | `UUID().uuidString` | Identity, and the value written to `selection` |
| `title` | `String` | Required | The marker's label |
| `latitude` | `Double` | Required | Marker latitude |
| `longitude` | `Double` | Required | Marker longitude |

The `coordinate` property returns the two values as a `CLLocationCoordinate2D`.

The default `id` is a new UUID each time a marker is created. If you build markers inside a view body and use `selection`, pass your own stable `id` so the selection still matches after the view updates.

## States

- **Selected.** With a `selection` binding, tapping a marker writes its `id` to the binding. MapKit draws the selected marker and handles deselection.
- **Static.** `interactionModes: []` turns off pan, zoom, rotate, and pitch.

There is no loading or empty state. A map with no markers shows the plain map.

## Accessibility

**VoiceOver.** The map view has the label "Map", which is a fixed English string. Each marker is a MapKit `Marker` created with its `title`. When the places matter, list them outside the map as well.

**Dynamic Type.** The component draws no text of its own. Marker titles and map labels are drawn by MapKit.

**Appearance.** MapKit follows the system light and dark appearance. Markers use `Colors.accent`, a semantic token.

**Motion.** The component adds no animation. Camera movement comes from MapKit and the user's gestures.

## Tokens used

- Color: `Colors.accent`
- Shape: `CornerRadius.media`

## Topics

### View

- ``PDSMap``

### Data

- ``PDSMapMarker``
