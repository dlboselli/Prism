# Story Ring

An avatar with a ring that shows whether a story is new or viewed, with an optional name below.

@Metadata {
    @TitleHeading("Content")
}

## Overview

@TabNavigator {
    @Tab("Preview") {
        ![Four avatars with story rings and names underneath.](storyring-preview)
    }

    @Tab("Usage") {
        ```swift
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: Spacing.md) {
                PDSStoryRing(initials: "SC", name: "Sarah", isViewed: false) {
                    openStory()
                }
                PDSStoryRing(image: "emily_profile", name: "Emily", isViewed: true)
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

A story ring wraps a ``PDSAvatar`` in a 2 point ring. The ring uses the accent color while the story is new and a muted color once it has been viewed.

The ring does not track viewing. Keep that state yourself and pass it in `isViewed`.

## API

Create a ring with `PDSStoryRing(initials:image:name:isViewed:size:onTap:)`. Every parameter has a default.

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `initials` | `String?` | `nil` | Initials shown in the avatar when `image` is `nil`. If both are `nil` the avatar shows "?" |
| `image` | `String?` | `nil` | The name of a local image asset. When set, it is used and `initials` is ignored |
| `name` | `String?` | `nil` | A one-line label under the avatar |
| `isViewed` | `Bool` | `false` | Ring color: accent when false, muted when true |
| `size` | ``PDSAvatarSize`` | `.large` | The avatar diameter |
| `onTap` | `(() -> Void)?` | `nil` | The action that runs when the ring is tapped |

There is no parameter for a remote image URL.

## Sizes

The size is the avatar diameter. The ring adds a 3 point gap on every side, so the whole control is 6 points wider than the avatar.

| Size | Avatar | With ring |
|---|---|---|
| `.xSmall` | 24 pt | 30 pt |
| `.small` | 32 pt | 38 pt |
| `.medium` | 40 pt | 46 pt |
| `.large` | 56 pt | 62 pt |
| `.xLarge` | 80 pt | 86 pt |

## States

- **New.** `isViewed: false` draws the ring in `Colors.accent`.
- **Viewed.** `isViewed: true` draws the ring in `Colors.separator`.

The component is always a `Button` with the system plain button style. Prism adds no pressed feedback of its own, and there is no disabled or loading state.

## Accessibility

**VoiceOver.** The ring is one element with the button trait. The label is the name followed by the state, for example "Sarah, new story" or "Sarah, viewed story". Without a `name` the label starts with "Story". The strings are fixed English text in the code.

**Dynamic Type.** The name uses `Typography.caption2` and scales. It is limited to one line and the component sets no width, so the layout around it decides whether a long name truncates. The avatar is a fixed size and does not scale.

**Appearance.** The ring and the name use semantic tokens. New and viewed are shown by ring color, and VoiceOver gets the state in the label.

**Motion.** None. The ring color changes without animation.

**Touch target.** The name label is part of the button and adds to the height when present.

## Tokens used

- Color: `Colors.accent`, `Colors.separator`, `Colors.textPrimary`
- Type: `Typography.caption2`
- Spacing: `Spacing.xxsPlus`

The ring gap of 3 points and the line width of 2 points are set in the component file.

## Topics

### View

- ``PDSStoryRing``
