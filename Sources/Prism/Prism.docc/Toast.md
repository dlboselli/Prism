# Toast

A short message that appears at the bottom of a view and dismisses itself.

@Metadata {
    @TitleHeading("Feedback and status")
}

## Overview

@TabNavigator {
    @Tab("Preview") {
        ![A toast that reads Friend request sent, with a check icon.](toast-preview)
    }

    @Tab("Usage") {
        ```swift
        @State private var showToast = false

        content
            .pdsToast(isPresented: $showToast, variant: .positive, message: "Request sent")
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

Present a toast with the `pdsToast(isPresented:variant:message:duration:)` modifier. Set the binding to `true` to show it. The modifier sets it back to `false` after `duration` seconds.

The toast is an overlay aligned to the bottom of the view you attach the modifier to, with `Spacing.lg` below it. Attach the modifier to a view that fills the screen. The modifier adds no horizontal margin, so a long message can reach the side edges of that view.

A toast has no button and cannot be tapped or swiped away. Use it for confirmation that needs no response.

## API

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `isPresented` | `Binding<Bool>` | Required | Shows the toast when true. Set to false by the modifier when the time is up |
| `variant` | ``PDSToastVariant`` | `.neutral` | The icon and its color |
| `message` | `String` | Required | The text, limited to two lines |
| `duration` | `Double` | `2.5` | Seconds on screen before it is dismissed |

The modifier applies ``PDSToastModifier``. The timer starts when the toast appears. Setting `isPresented` to `true` again while a toast is showing does not restart it.

To place the toast view yourself, use `PDSToast(variant:message:)`. It has no defaults and no timer.

## Variants

The variant changes only the icon and the icon color. The text and the glass are the same for all four.

| Variant | SF Symbol | Icon color | Use it for |
|---|---|---|---|
| `.neutral` | `info.circle.fill` | `Colors.iconSecondary` | General information |
| `.positive` | `checkmark.circle.fill` | `Colors.positive` | An action that succeeded |
| `.negative` | `exclamationmark.circle.fill` | `Colors.negative` | An action that failed |
| `.warning` | `exclamationmark.triangle.fill` | `Colors.warning` | Something that needs attention |

``PDSToastVariant`` exposes these as its `icon` and `iconColor` properties.

## Accessibility

**VoiceOver.** The icon and the message are combined into one element. The toast leaves after `duration` seconds.

**Dynamic Type.** The message uses `Typography.headline4` and scales. There is no fixed height, but the two line limit truncates long messages, sooner at large text sizes. The icon is a fixed 16 point system font and does not scale.

**Appearance.** Text and icon colors are semantic tokens with light and dark values. The toast sits on a Liquid Glass capsule, which the system adapts to the appearance and to the Reduce Transparency and Increase Contrast settings. The variant is shown by both icon shape and color.

**Motion.** The modifier reads `accessibilityReduceMotion`. By default the toast slides up from the bottom edge with a fade, using `Motion.springGentle`. With Reduce Motion on, it fades only, using `Motion.quick`.

## Tokens used

- Color: `Colors.textPrimary`, `Colors.iconSecondary`, `Colors.positive`, `Colors.negative`, `Colors.warning`
- Type: `Typography.headline4`
- Spacing: `Spacing.xs`, `Spacing.sm`, `Spacing.md`, `Spacing.lg`
- Shape: `IconSize.medium`
- Motion: `Motion.springGentle`, `Motion.quick`

## Topics

### View

- ``PDSToast``

### Presentation

- ``PDSToastModifier``

### Options

- ``PDSToastVariant``
