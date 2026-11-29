# Section Header

A title for a group of list or feed content, with an optional action on the trailing side.

@Metadata {
    @TitleHeading("Content")
}

## Overview

@TabNavigator {
    @Tab("Preview") {
        ![Two section headers. One has a See all link.](sectionheader-preview)
    }

    @Tab("Usage") {
        ```swift
        PDSSectionHeader("Today")

        PDSSectionHeader("Suggested for you", actionTitle: "See all") {
            showAllSuggestions()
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

``PDSSectionHeader`` is one row. The title sits at the leading edge. If you pass an action title, a text button sits at the trailing edge.

The header adds its own padding, `Spacing.md` on the sides and `Spacing.xs` above and below. It has no background.

## API

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `title` (unlabeled) | `String` | required | The section title |
| `actionTitle` | `String?` | `nil` | Shows a trailing text button with this title |
| `action` | `(() -> Void)?` | `nil` | Called when the trailing button is tapped |

The button appears when `actionTitle` is set, so pass `action` together with it. An `action` with no `actionTitle` shows no button.

## Accessibility

**VoiceOver.** The title has the header trait, so it appears in the headings rotor. The action is a system `Button` and reads its title followed by "button".

**Dynamic Type.** Both texts use `Typography` styles and scale. There is no fixed height, so the row grows with its text. The title has no line limit and wraps when it is long.

**Appearance.** The title uses `Colors.textPrimary` and the action uses `Colors.textAccent`. Both are semantic tokens with a light and a dark value.

**Motion.** There is no animation.

**Touch target.** The action button's tappable area is its text, which is one line of 13 pt type at the default text size.

## Tokens used

- Color: `Colors.textPrimary`, `Colors.textAccent`
- Type: `Typography.headline4Emphasized`, `Typography.caption1Emphasized`
- Spacing: `Spacing.xs`, `Spacing.md`

## Topics

### Views

- ``PDSSectionHeader``
