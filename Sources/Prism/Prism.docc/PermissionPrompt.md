# Permission Prompt

A card that explains why the app needs a permission, shown before the system permission dialog.

@Metadata {
    @TitleHeading("Feedback and status")
}

## Overview

@TabNavigator {
    @Tab("Preview") {
        ![A location permission prompt with an icon, a title, a message, and two buttons.](permissionprompt-preview)
    }

    @Tab("Usage") {
        ```swift
        PDSPermissionPrompt(
            icon: "location.fill",
            title: "See what's nearby",
            message: "Prism uses your location to show places around you.",
            allowTitle: "Allow location",
            onAllow: { requestLocation() },
            onDismiss: { isShowingPrompt = false }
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

``PDSPermissionPrompt`` stacks an icon in a tinted circle, a title, a message, and two full width buttons. It is a plain view. You decide where it appears, and you request the permission yourself in `onAllow`.

The card does not dismiss itself. Hide it from both closures.

## API

`PDSPermissionPrompt(icon:title:message:allowTitle:dismissTitle:onAllow:onDismiss:)`

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `icon` | `String` | required | SF Symbol name shown in the circle |
| `title` | `String` | required | The headline, centered |
| `message` | `String` | required | The explanation under the title, centered and wrapping |
| `allowTitle` | `String` | `"Allow"` | Label of the primary button |
| `dismissTitle` | `String` | `"Not now"` | Label of the secondary button |
| `onAllow` | `(() -> Void)?` | `nil` | Called when the primary button is tapped |
| `onDismiss` | `(() -> Void)?` | `nil` | Called when the secondary button is tapped |

The primary button uses `pdsButton(variant: .primary, width: .fullWidth)` and the secondary button uses `pdsButton(variant: .secondary, width: .fullWidth)`. Both are the medium size. See <doc:Button>.

There are no variants, sizes, or states. Both buttons stay enabled when their closure is `nil`.

## Accessibility

**VoiceOver.** The icon and its circle are hidden. The title and message are combined into one element and read together. The two buttons are standard `Button` views, so each reads its title followed by "button".

**Dynamic Type.** The title, the message, and the button labels use type styles anchored to system text styles. The title and message wrap onto as many lines as they need, and the card has no fixed height. The icon is a fixed 24 points inside a fixed 56 point circle and does not scale.

**Appearance.** The card, text, and icon colors are semantic tokens with light and dark values. The shadow is a fixed black at 10 percent opacity.

**Motion.** The card has no animation of its own. The buttons have the press feedback described in <doc:Button>.

**Touch target.** The buttons are 36 points tall at minimum and span the card width.

## Tokens used

- Color: `Colors.accent`, `Colors.accentSubtle`, `Colors.textPrimary`, `Colors.textSecondary`, `Colors.backgroundCard`
- Type: `Typography.headline3Emphasized`, `Typography.body3`
- Spacing: `Spacing.xxs`, `Spacing.xs`, `Spacing.md`, `Spacing.lg`
- Shape: `CornerRadius.cardLarge`, `IconSize.xLarge`
- Shadow: `Shadows.floating`

## Topics

### Prompt

- ``PDSPermissionPrompt``
