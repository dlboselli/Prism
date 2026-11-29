# Badge

A small capsule label for status, counts, and categories, in five variants and three sizes.

@Metadata {
    @TitleHeading("Content")
}

## Overview

@TabNavigator {
    @Tab("Preview") {
        ![Badges in tinted and solid color variants, in three sizes, and with icons.](badge-preview)
    }

    @Tab("Usage") {
        ```swift
        PDSBadge("Verified", icon: "checkmark.seal.fill", variant: .accent)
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

``PDSBadge`` shows a short piece of text with an optional SF Symbol in front of it. It is a label and has no action.

Static factories cover three other shapes: a count, a dot, and an icon with no text.

```swift
PDSBadge.count(5)
PDSBadge.dot(variant: .positive)
PDSBadge.icon("star.fill", variant: .accent)
```

## API

The initializer is `init(_:icon:variant:size:isSolid:)`.

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `text` (unlabeled) | `String` | Required | The label, kept to one line |
| `icon` | `String?` | `nil` | An SF Symbol name shown before the text |
| `variant` | ``PDSBadgeVariant`` | `.neutral` | The color pair |
| `size` | ``PDSBadgeSize`` | `.medium` | Type style, icon size, and padding |
| `isSolid` | `Bool` | `false` | A saturated fill with white text when true |

### Factories

| Factory | Returns | Defaults | What it draws |
|---|---|---|---|
| `count(_:max:variant:size:)` | `PDSBadge` | `max: 99`, `variant: .negative`, `size: .small` | A solid badge with the number. A count above `max` shows as the maximum followed by a plus sign |
| `dot(variant:size:)` | `some View` | `variant: .negative`, `size: .medium` | A plain circle in the variant's solid color |
| `icon(_:variant:size:isSolid:)` | `PDSBadge` | `variant: .neutral`, `size: .medium`, `isSolid: false` | A badge with a symbol and no text |

### Status badge

``PDSStatusBadge`` is a badge with a fixed text, variant, and icon for each case of ``PDSStatusBadge/Status``. Its initializer is `init(_:showIcon:size:)`, where `showIcon` defaults to `true` and `size` defaults to `.medium`.

```swift
PDSStatusBadge(.pending)
```

| Status | Text | Variant | Icon |
|---|---|---|---|
| `.active` | "Active" | `.positive` | `checkmark.circle.fill` |
| `.inactive` | "Inactive" | `.neutral` | `minus.circle.fill` |
| `.pending` | "Pending" | `.accent` | `clock.fill` |
| `.success` | "Success" | `.positive` | `checkmark.circle.fill` |
| `.error` | "Error" | `.negative` | `xmark.circle.fill` |
| `.warning` | "Warning" | `.warning` | `exclamationmark.triangle.fill` |

The status text is a fixed English string.

## Variants

| Variant | Default look | Solid look |
|---|---|---|
| `.neutral` | `Colors.textSecondary` on `Colors.backgroundSubtle` | Same as the default look |
| `.accent` | `Colors.accent` on `Colors.accentSubtle` | White on `Colors.accent` |
| `.positive` | `Colors.positive` on `Colors.positiveSubtle` | White on `Colors.positive` |
| `.negative` | `Colors.negative` on `Colors.negativeSubtle` | White on `Colors.negative` |
| `.warning` | `Colors.warning` on `Colors.warningSubtle` | White on `Colors.warning` |

## Sizes

| Size | Type style | Icon | Padding, horizontal and vertical | Dot |
|---|---|---|---|---|
| `.small` | `Typography.caption1Emphasized`, 13 pt | 10 pt | 6 pt and 2 pt | 6 pt |
| `.medium` | `Typography.caption1Emphasized`, 13 pt | 12 pt | 8 pt and 4 pt | 8 pt |
| `.large` | `Typography.button2`, 15 pt | 14 pt | 10 pt and 6 pt | 10 pt |

Small and medium share a type style. They differ in padding and icon size.

## Accessibility

**VoiceOver.** A badge combines its children into one element, so the icon and text are read together.

- Add `accessibilityLabel(_:)` to an icon-only badge from `icon(_:variant:size:isSolid:)`.
- A count badge is read as the number. Add a label that says what is being counted.
- Pair a dot with text or add a label, so its meaning is not carried by color alone.

**Dynamic Type.** Text uses `Typography` styles and scales with the user's setting. Height comes from padding, so nothing clips vertically. Text is limited to one line and truncates if the badge runs out of width. Icon and dot sizes are fixed.

**Appearance.** Every variant color is a semantic token with a light and a dark value. Solid text is white.

**Motion.** There is no animation.

## Tokens used

- Color: `Colors.backgroundSubtle`, `accentSubtle`, `positiveSubtle`, `negativeSubtle`, `warningSubtle`, `textSecondary`, `accent`, `positive`, `negative`, `warning`
- Type: `Typography.caption1Emphasized`, `button2`
- Spacing: `Spacing.xxs`

The shape is a `Capsule`. Padding and icon sizes are set in the component file.

## Topics

### Views

- ``PDSBadge``
- ``PDSStatusBadge``

### Options

- ``PDSBadgeVariant``
- ``PDSBadgeSize``
- ``PDSStatusBadge/Status``
