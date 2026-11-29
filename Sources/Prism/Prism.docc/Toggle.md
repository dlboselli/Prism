# Toggle

A switch for an on or off setting, in three layouts.

@Metadata {
    @TitleHeading("Actions")
}

## Overview

@TabNavigator {
    @Tab("Preview") {
        ![Toggles: standard, with a description, and switch only.](toggle-preview)
    }

    @Tab("Usage") {
        ```swift
        Toggle("Notifications", isOn: $notificationsOn)
            .pdsToggle()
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

A Prism toggle is a SwiftUI `Toggle` with a style applied. The style sets the label's type and color and tints the system switch with the accent color. Because the switch is the system one, it follows the look of the iOS version it runs on.

Only the switch responds to taps. The label is not part of the tap area.

## API

Three modifiers apply the three styles. Each takes `isEnabled`, which defaults to `true`.

| Modifier | Style | Layout |
|---|---|---|
| `pdsToggle(isEnabled:)` | ``PDSToggleStyle`` | Label on the leading side, switch on the trailing side |
| `pdsToggle(description:isEnabled:)` | ``PDSToggleWithDescriptionStyle`` | Label with a second line of description under it, switch aligned to the top |
| `pdsCompactToggle(isEnabled:)` | ``PDSCompactToggleStyle`` | Switch only. The toggle's label is not shown |

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `description` | `String` | Required | Secondary text under the label. Only on `pdsToggle(description:isEnabled:)` |
| `isEnabled` | `Bool` | `true` | Disables the switch and dims the label when false |

```swift
Toggle("Push Notifications", isOn: $pushOn)
    .pdsToggle(description: "Receive notifications about activity on your posts")
```

### Switch

`PDSSwitch(isOn:isEnabled:)` is the system switch by itself, tinted with the accent color, for layouts where you place the label yourself.

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `isOn` | `Binding<Bool>` | Required | The value. A tap flips it |
| `isEnabled` | `Bool` | `true` | Whether the switch can be changed |

The size of the switch is the system's.

## States

- **Off.** The system's off track, with the thumb on the leading side.
- **On.** The track is tinted with `Colors.accent`, with the thumb on the trailing side. The system animates the change.
- **Disabled.** `isEnabled: false` disables the switch, which the system dims, and turns the label and description `Colors.textDisabled`. The thumb still shows the on or off position.

Use `isEnabled: false` to disable a toggle. `disabled(true)` on the `Toggle` disables the switch without changing the label color.

The switch responds to taps and to dragging the thumb.

## Accessibility

**VoiceOver.** The system switch reads the toggle's label, its value, and its trait in the user's language. The compact style hides the label on screen and still reads it. ``PDSSwitch`` has no label of its own, so add `accessibilityLabel(_:)` to it.

**Dynamic Type.** The label uses `Typography.body2` and the description uses `Typography.body4`. Both scale and can wrap. The switch stays the system's size.

**Appearance.** Text colors are semantic tokens. The system draws the switch in both appearances. On and off are shown by thumb position as well as track color.

**Motion.** The system animates the thumb and follows the Reduce Motion setting.

**Touch target.** The tap area is the system switch.

## Tokens used

- Color: `Colors.accent`, `Colors.textPrimary`, `Colors.textSecondary`, `Colors.textDisabled`
- Type: `Typography.body2`, `Typography.body4`
- Spacing: `Spacing.xxs`

## Topics

### Styles

- ``PDSToggleStyle``
- ``PDSToggleWithDescriptionStyle``
- ``PDSCompactToggleStyle``

### Switch

- ``PDSSwitch``
