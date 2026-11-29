# Map Callout

A small tappable bubble with a title, an optional subtitle, and a pointer, for use as a map annotation.

@Metadata {
    @TitleHeading("Maps")
}

## Overview

@TabNavigator {
    @Tab("Preview") {
        ![Two map callouts. One has a title and a distance. The other has a title only.](mapcallout-preview)
    }

    @Tab("Usage") {
        ```swift
        Map {
            Annotation("Ferry Building", coordinate: coordinate) {
                PDSMapCallout(
                    title: "Ferry Building",
                    subtitle: "0.4 mi",
                    onTap: { showPlace() }
                )
            }
        }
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

``PDSMapCallout`` is a view you place inside a MapKit `Annotation`. It draws a rounded bubble with a downward pointer under it, so the pointer tip marks the coordinate.

The bubble hugs its text. The title and the subtitle are each limited to one line and truncate when they run out of room.

## API

`PDSMapCallout(title:subtitle:onTap:)`

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `title` | `String` | required | The main line, set in `Typography.headline4` |
| `subtitle` | `String?` | `nil` | A second line under the title, set in `Typography.caption2`. Left out when `nil` |
| `onTap` | `(() -> Void)?` | `nil` | Called when the callout is tapped |

There are no variants or sizes.

## States

The callout has no selected or disabled state. It is always a `Button` with the `.plain` style, including when `onTap` is `nil`.

## Accessibility

**VoiceOver.** The callout is one element. Its children are combined, so it reads the title, then the subtitle, then "button". The pointer is a shape and adds nothing to the label.

**Dynamic Type.** Both text styles are anchored to system text styles and scale with the user's setting. There is no fixed height, so the bubble grows with its text. Each line is limited to one line, so long names truncate sooner at large sizes.

**Appearance.** The bubble and its pointer are one Liquid Glass shape, which the system adapts to the appearance and to the map behind it. The text uses `Colors.textPrimary` and `Colors.textSecondary`, which have light and dark values.

**Motion.** The callout has no animation.

**Touch target.** With a title only, the bubble is about 36 points tall plus a 7 point pointer. A callout with a subtitle is taller than 44 points.

## Tokens used

- Color: `Colors.textPrimary`, `Colors.textSecondary`
- Type: `Typography.headline4`, `Typography.caption2`
- Spacing: `Spacing.sm`, `Spacing.xs`
- Shape: `CornerRadius.medium`

## Topics

### Callout

- ``PDSMapCallout``
