# Place Card

A tappable row for a map place, with a map thumbnail, a name, an optional subtitle, and an optional distance.

@Metadata {
    @TitleHeading("Maps")
}

## Overview

@TabNavigator {
    @Tab("Usage") {
        ```swift
        PDSPlaceCard(
            name: "Coit Tower",
            subtitle: "Landmark",
            distance: "1.2 mi",
            latitude: 37.8024,
            longitude: -122.4058,
            onTap: { showPlace() }
        )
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

``PDSPlaceCard`` shows a 64 point square map centered on a coordinate, the place text beside it, and a chevron at the trailing edge. The whole card is one button.

The thumbnail is a live ``PDSMap`` with a span of 0.008 degrees, interaction turned off, and hit testing disabled. It is not a snapshot image, so each card on screen holds a map view. There is no parameter for a photo in place of the map.

## API

`PDSPlaceCard(name:subtitle:distance:latitude:longitude:onTap:)`

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `name` | `String` | required | The place name, one line, in `Typography.headline4` |
| `subtitle` | `String?` | `nil` | A category or address line, one line, in `Typography.caption1` |
| `distance` | `String?` | `nil` | A formatted distance such as "1.2 mi", in `Typography.caption2` |
| `latitude` | `Double` | required | Latitude of the map center |
| `longitude` | `Double` | required | Longitude of the map center |
| `onTap` | `(() -> Void)?` | `nil` | Called when the card is tapped |

The card formats nothing. Pass `distance` as display text.

There are no variants or sizes.

## States

The card has no selected, disabled, or loading state. It is a `Button` with the `.plain` style, including when `onTap` is `nil`.

## Accessibility

**VoiceOver.** The card's children are combined into one element with the button trait, so the name, subtitle, and distance read together.

**Dynamic Type.** All three text styles are anchored to system text styles and scale. The card has no fixed height and grows with its text. The name and subtitle are limited to one line and truncate. The map thumbnail stays 64 points square and the chevron stays 14 points.

**Appearance.** The card, text, and chevron use semantic tokens with light and dark values. The map follows the system appearance. The shadow is a fixed black at 10 percent opacity.

**Motion.** The card has no animation.

## Tokens used

- Color: `Colors.backgroundCard`, `Colors.textPrimary`, `Colors.textSecondary`, `Colors.iconSecondary`
- Type: `Typography.headline4`, `Typography.caption1`, `Typography.caption2`
- Spacing: `Spacing.sm`, `Spacing.xxxs`
- Shape: `CornerRadius.card`, `CornerRadius.mediaSmall`, `IconSize.small`
- Shadow: `Shadows.raised`

## Topics

### Card

- ``PDSPlaceCard``
