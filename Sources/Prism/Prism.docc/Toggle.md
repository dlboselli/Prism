# Toggle

A switch for an on or off setting, in three layouts.

## Overview

A Prism toggle is a SwiftUI `Toggle` with a style applied. The style lays out the label and draws a custom switch, ``PDSSwitch``, in place of the system one.

```swift
Toggle("Notifications", isOn: $notificationsOn)
    .pdsToggle()
```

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
| `isEnabled` | `Bool` | `true` | Disabled colors and behavior when false |

```swift
Toggle("Push Notifications", isOn: $pushOn)
    .pdsToggle(description: "Receive notifications about activity on your posts")
```

### Switch

`PDSSwitch(isOn:isEnabled:)` is the switch by itself, for layouts where you place the label yourself.

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `isOn` | `Binding<Bool>` | Required | The value. A tap flips it |
| `isEnabled` | `Bool` | `true` | Disabled colors, and whether a tap changes the value |

The switch is a fixed size: a 51 by 31 point track with a 27 point thumb.

## States

- **Off.** Track in `Colors.switchOffBackground`, thumb on the leading side.
- **On.** Track in `Colors.switchOnBackground`, thumb on the trailing side. The thumb slides with `Motion.standard`.
- **Disabled.** `isEnabled: false` uses `Colors.switchDisabledBackground` and `Colors.switchDisabledHandle`, removes the thumb shadow, turns the label and description `Colors.textDisabled`, and ignores taps. The thumb still shows the on or off position.

The styles do not read SwiftUI's `isEnabled` environment value. `disabled(true)` on the `Toggle` blocks the tap but does not switch to the disabled color tokens. Pass `isEnabled: false` to get the disabled look.

The switch responds to taps only. It cannot be dragged.

## Accessibility

**VoiceOver.** The switch is one element with the label "Toggle", the value "On" or "Off", the button trait, and the hint "Double tap to toggle". Known gaps:

- The label is always the fixed string "Toggle". The toggle's own label is a separate text element and is not attached to the switch, so a screen with several toggles reads each switch the same way. With `pdsCompactToggle(isEnabled:)` the label is dropped and is not read at all.
- The switch uses the button trait, not a toggle or switch trait.
- When disabled, the switch adds the static text trait and the hint "Disabled". The underlying button is not disabled, so VoiceOver does not read it as "dimmed".
- All of these strings are fixed English text and are not localized.

**Dynamic Type.** The label uses `Typography.body2` and the description uses `Typography.body4`. Both scale and can wrap. The switch stays a fixed size, like the system switch.

**Appearance.** Track, thumb, and text colors are semantic tokens. On and off are shown by thumb position as well as track color.

**Motion.** The thumb moves 20 points over 0.2 seconds when the value changes. The code does not check `accessibilityReduceMotion`.

**Touch target.** The tap area is the 51 by 31 point switch. Its height is below the 44 point minimum that Apple recommends, and the row around it does not add to the target.

## Tokens used

- Color: `Colors.switchOnBackground`, `Colors.switchOnHandle`, `Colors.switchOffBackground`, `Colors.switchOffHandle`, `Colors.switchDisabledBackground`, `Colors.switchDisabledHandle`, `Colors.textPrimary`, `Colors.textSecondary`, `Colors.textDisabled`
- Type: `Typography.body2`, `Typography.body4`
- Spacing: `Spacing.xxs`
- Shadow: `Shadows.raised`
- Motion: `Motion.standard`

The track and thumb dimensions are literal values in the code, not tokens.

## Topics

### Styles

- ``PDSToggleStyle``
- ``PDSToggleWithDescriptionStyle``
- ``PDSCompactToggleStyle``

### Switch

- ``PDSSwitch``
