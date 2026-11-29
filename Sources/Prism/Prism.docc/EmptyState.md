# Empty State

A centered symbol, title, and optional message and button for a view with nothing to show.

@Metadata {
    @TitleHeading("Feedback and status")
}

## Overview

@TabNavigator {
    @Tab("Preview") {
        ![Two empty states. One has an icon, a title, a message, and a button. The other has an icon and a title.](emptystate-preview)
    }

    @Tab("Usage") {
        ```swift
        PDSEmptyState(
            icon: "bell",
            title: "No activity yet",
            message: "When people interact with you, it shows up here.",
            actionTitle: "Find friends",
            action: { showFriendSearch() }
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

``PDSEmptyState`` fills the available width and stacks its parts vertically. It does not set its own height, so place it in a container that centers it.

Only `icon` and `title` are required. Leave out the message and the button when the title says enough.

## API

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `icon` | `String` | Required | An SF Symbol name |
| `title` | `String` | Required | The headline |
| `message` | `String?` | `nil` | A second line of explanation, centered |
| `actionTitle` | `String?` | `nil` | The button title. The button shows only when this is set |
| `action` | `(() -> Void)?` | `nil` | Called when the button is tapped |

The button shows whenever `actionTitle` is set, so pass `action` together with it.

## States

The component has no states of its own. The button is a medium `.primarySubtle` Prism button and has that button's pressed state. See <doc:Button>.

## Accessibility

**VoiceOver.** The symbol is decorative and hidden. The title and message are combined into one element, so they are read together. The button is a standard `Button` and reads as its title followed by "button".

**Dynamic Type.** The title uses `Typography.headline2Emphasized` and the message uses `Typography.body3`. Both scale and wrap. The symbol is 48 points in a fixed 64 point frame and does not scale. No text sits inside a fixed height.

**Appearance.** Every color is a semantic token with a light and a dark value.

**Motion.** There is no animation apart from the button's press feedback.

**Layout.** The message is center aligned when it wraps. Keep titles to one line.

## Tokens used

- Color: `Colors.iconSecondary`, `Colors.textPrimary`, `Colors.textSecondary`
- Type: `Typography.headline2Emphasized`, `Typography.body3`
- Spacing: `Spacing.xxs`, `Spacing.md`, `Spacing.xl`
- Shape: `IconSize.display`

## Topics

### View

- ``PDSEmptyState``
