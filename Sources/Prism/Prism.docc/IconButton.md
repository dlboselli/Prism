# Icon Button

A button whose label is one SF Symbol, in eight color variants and four sizes, plus a two-state toggle version.

@Metadata {
    @TitleHeading("Actions")
}

## Overview

@TabNavigator {
    @Tab("Preview") {
        ![Icon buttons in four sizes and four color variants.](iconbutton-preview)
    }

    @Tab("Usage") {
        ```swift
        Button { share() } label: {
            Image(systemName: "square.and.arrow.up")
        }
        .pdsIconButtonStyle(accessibilityLabel: "Share")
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

An icon button is a SwiftUI `Button` with an `Image` label and ``PDSIconButtonStyle`` applied. The style sets the symbol size, color, hit area, and press feedback.

For a control that switches between two symbols, use ``PDSToggleIconButton``:

```swift
PDSToggleIconButton(
    defaultIcon: "heart",
    activeIcon: "heart.fill",
    isActive: $isLiked,
    activeVariant: .negative,
    accessibilityLabel: "Like"
)
```

Always pass `accessibilityLabel`. Without it the button is announced as "Button".

## API

Apply the style with `pdsIconButtonStyle(size:variant:renderingMode:effect:isEnabled:accessibilityLabel:)`.

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `size` | ``PDSIconButtonSize`` | `.regular` | Symbol size, weight, and hit area |
| `variant` | ``PDSIconButtonVariant`` | `.primary` | Color |
| `renderingMode` | ``PDSSymbolRenderingMode`` | `.monochrome` | How symbol layers are colored |
| `effect` | ``PDSIconButtonEffect`` | `.bounce` | Press feedback |
| `isEnabled` | `Bool` | `true` | Disabled color when false. Add `disabled(true)` to block taps |
| `accessibilityLabel` | `String?` | `nil` | The VoiceOver label. Pass one for every button |

`pdsIconButton(size:variant:isEnabled:accessibilityLabel:)` is an older, shorter form that keeps the default rendering mode and effect.

### PDSToggleIconButton

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `defaultIcon` | `String` | Required | Symbol shown while inactive |
| `activeIcon` | `String` | Required | Symbol shown while active |
| `isActive` | `Binding<Bool>` | Required | The state. Toggled on tap |
| `size` | ``PDSIconButtonSize`` | `.regular` | Symbol size and hit area |
| `defaultVariant` | ``PDSIconButtonVariant`` | `.secondary` | Color while inactive |
| `activeVariant` | ``PDSIconButtonVariant`` | `.accent` | Color while active |
| `renderingMode` | ``PDSSymbolRenderingMode`` | `.monochrome` | How symbol layers are colored |
| `accessibilityLabel` | `String?` | `nil` | The VoiceOver label. Falls back to "Button" |
| `action` | `(() -> Void)?` | `nil` | Called after the state changes |

## Variants

| Variant | Token | Use it for |
|---|---|---|
| `.primary` | `Colors.iconPrimary` | Standard actions |
| `.secondary` | `Colors.iconSecondary` | Quieter actions |
| `.accent` | `Colors.accent` | An active or highlighted action |
| `.negative` | `Colors.negative` | Destructive actions |
| `.onMediaPrimary` | `Colors.iconPrimaryOnImage` | On a photo or video |
| `.onMediaSecondary` | `Colors.iconSecondaryOnImage` | Quieter, on a photo or video |
| `.onColorPrimary` | `Colors.iconPrimaryOnEmphasis` | On a saturated color |
| `.onColorSecondary` | `Colors.iconSecondaryOnEmphasis` | Quieter, on a saturated color |

## Sizes

| Size | Symbol | Hit area | Weight |
|---|---|---|---|
| `.large` | 28 pt | 48 pt | Regular |
| `.regular` | 24 pt | 44 pt | Medium |
| `.small` | 20 pt | 40 pt | Medium |
| `.compact` | 16 pt | 36 pt | Semibold |

## Effects

| Effect | On press |
|---|---|
| `.none` | Scales to 92 percent with `Motion.quick` |
| `.bounce` | Scales to 85 percent with `Motion.pop` and plays the symbol bounce |
| `.pulse` | Scales to 92 percent with `Motion.quick` and plays the symbol pulse |
| `.wiggle` | Scales to 92 percent with `Motion.quick` and plays the symbol wiggle |

## States

- **Pressed.** The symbol drops to 70 percent opacity and the effect above plays.
- **Disabled.** `isEnabled: false` switches to `Colors.iconDisabled`, or the on-image or on-emphasis disabled color. It changes color only. The action still fires, so also add `disabled(true)` to the button.
- **Active.** ``PDSToggleIconButton`` swaps to `activeIcon` and `activeVariant` with a symbol replace transition and a bounce. It has no disabled option.

## Accessibility

**VoiceOver.** The style sets the label from `accessibilityLabel`. Pass one for every icon button. ``PDSToggleIconButton`` also sets the value "On" or "Off" and the hint "Double tap to toggle". These strings are fixed English.

**Dynamic Type.** The symbol size and the square frame are fixed. Icon buttons do not scale with the user's text size.

**Appearance.** Every variant is a semantic token with a light and a dark value. Use the on-media and on-color variants when the button sits on a photo or a saturated color.

**Motion.** Press feedback is a scale and, by default, a symbol bounce. The toggle adds a second bounce and a replace transition. Pass `effect: .none` for the quietest feedback, which still scales.

**Touch target.** The frame is the hit area. `.large` and `.regular` meet the 44 point minimum that Apple recommends. `.small` and `.compact` are 40 and 36 points, so use them only inside a larger tappable row or with spacing around them.

## Tokens used

- Color: `Colors.iconPrimary`, `iconSecondary`, `accent`, `negative`, `iconPrimaryOnImage`, `iconSecondaryOnImage`, `iconPrimaryOnEmphasis`, `iconSecondaryOnEmphasis`, `iconDisabled`, `iconDisabledOnImage`, `iconDisabledOnEmphasis`
- Motion: `Motion.quick`, `Motion.pop`

Symbol sizes and hit areas are fixed values in ``PDSIconButtonSize``, not `IconSize` tokens.

## Topics

### Style

- ``PDSIconButtonStyle``
- ``IconButtonEffectModifier``

### Views

- ``PDSToggleIconButton``

### Options

- ``PDSIconButtonSize``
- ``PDSIconButtonVariant``
- ``PDSIconButtonEffect``
