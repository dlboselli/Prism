# Avatar

A circular profile image in five sizes, with five image sources, an optional status badge, and a stacked group view.

@Metadata {
    @TitleHeading("Content")
}

## Overview

@TabNavigator {
    @Tab("Preview") {
        ![Avatars in five sizes, and four source types: placeholder, symbol, initials, and fallback.](avatar-preview)
    }

    @Tab("Usage") {
        ```swift
        PDSAvatar(
            source: .url(profileURL, fallback: "JD"),
            size: .medium,
            badge: .online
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

``PDSAvatar`` draws a circle filled by a remote image, a local image, an SF Symbol, initials, or a placeholder. A remote image falls back to initials or the placeholder while it loads and when it fails.

Use ``PDSAvatarStack`` to show several people in one overlapping row.

```swift
PDSAvatarStack(initials: ["AB", "CD", "EF", "GH"], size: .small, maxVisible: 3)
```

## API

The main initializer is `init(source:size:badge:)`.

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `source` | ``PDSAvatarSource`` | Required | Where the image comes from |
| `size` | ``PDSAvatarSize`` or `CGFloat` | `.medium` | The diameter. A `CGFloat` sets a custom diameter in points and has no default |
| `badge` | ``PDSAvatarBadgeType``? | `nil` | A status badge at the bottom trailing edge |

Convenience initializers build the source for you: `init(url:size:badge:)`, `init(url:fallbackInitials:size:badge:)`, `init(image:size:badge:)`, `init(initials:size:badge:)`, `init(systemImage:size:badge:)`, and `init(size:badge:)` for the placeholder. All of them except the placeholder one also accept a `CGFloat` size.

With a custom `CGFloat` size the icon is 45 percent of the diameter, the initials 35 percent, and the badge 30 percent.

### Sources

| Source | What it shows |
|---|---|
| `.url(URL?, fallback: String? = nil)` | A remote image loaded with `AsyncImage`. Shows the fallback initials, or the placeholder if there are none, while loading, on failure, and when the URL is `nil` |
| `.asset(String)` | An image loaded by name with `UIImage(named:)`. Shows the placeholder if the image is not found |
| `.systemImage(String)` | An SF Symbol on the placeholder background |
| `.initials(String)` | The first two characters, uppercased, on the accent color |
| `.placeholder` | The `person.fill` symbol on the placeholder background |

### Badge types

| Badge | Look |
|---|---|
| `.online` | Dot in `Colors.avatarOnlineIndicator` |
| `.offline` | Dot in `Colors.avatarOfflineIndicator` |
| `.away` | Dot in `Colors.warning` |
| `.count(Int)` | The number in white on `Colors.negative`. Values above 99 show as "99+" |
| `.icon(String)` | A white SF Symbol on `Colors.accent` |

Badges are drawn by ``PDSAvatarBadge`` with a ring in `Colors.backgroundSurface`. The ring color cannot be changed.

### Avatar stack

``PDSAvatarStack`` has three initializers that differ in the first parameter: `init(sources:size:maxVisible:borderColor:)`, `init(urls:size:maxVisible:borderColor:)`, and `init(initials:size:maxVisible:borderColor:)`.

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `sources`, `urls`, or `initials` | `[PDSAvatarSource]`, `[URL?]`, or `[String]` | Required | The people to show, in order |
| `size` | ``PDSAvatarSize`` | `.small` | The diameter of each avatar |
| `maxVisible` | `Int` | `3` | How many avatars to draw before the overflow circle |
| `borderColor` | `Color` | `Colors.backgroundSurface` | The 2 pt ring around each avatar. Match it to the background behind the stack |

Each avatar overlaps the one before it by 24 percent of the diameter. When there are more people than `maxVisible`, a final circle with an ellipsis is added. It does not show how many are hidden.

## Sizes

| Size | Diameter | Initials | Badge |
|---|---|---|---|
| `.xSmall` | 24 pt | 10 pt | 8 pt |
| `.small` | 32 pt | 12 pt | 10 pt |
| `.medium` | 40 pt | 14 pt | 12 pt |
| `.large` | 56 pt | 20 pt | 16 pt |
| `.xLarge` | 80 pt | 28 pt | 20 pt |

## States

- **Loading and failed.** A `.url` source shows its fallback during both. There is no spinner or skeleton.
- **Empty.** A `nil` URL with no fallback, an empty fallback string, or a missing asset shows the placeholder.

An avatar is not a control and has no pressed or selected state. Wrap it in a `Button` to make it tappable.

## Accessibility

**VoiceOver.** An initials avatar is read as its letters. Add `accessibilityLabel(_:)` with the person's name, or `accessibilityHidden(true)` when the name is shown beside it. For badges:

- `.online`, `.offline`, and `.away` are labeled "Online", "Offline", and "Away".
- `.count` is read as the number.
- The stack's overflow circle is labeled "More people".

**Dynamic Type.** An avatar is a fixed size by design. Initials and the count badge use fixed sizes.

**Appearance.** Backgrounds, initials, and rings use semantic tokens with light and dark values. The count badge text and the icon badge symbol are white, and the stack's overflow overlay is black at 40 percent.

**Motion.** There is no animation. A loaded image replaces the fallback without a transition.

## Tokens used

- Color: `Colors.avatarPlaceholderBackground`, `avatarInitialsBackground`, `avatarOnlineIndicator`, `avatarOfflineIndicator`, `iconPlaceholder`, `textPrimaryOnEmphasis`, `backgroundSurface`, `warning`, `negative`, `accent`
- Icon size: `IconSize.xxSmall`, `xSmall`, `small`, `large`, `xxLarge` (used as initials font sizes)

## Topics

### Views

- ``PDSAvatar``
- ``PDSAvatarStack``
- ``PDSAvatarBadge``

### Options

- ``PDSAvatarSize``
- ``PDSAvatarSource``
- ``PDSAvatarBadgeType``
