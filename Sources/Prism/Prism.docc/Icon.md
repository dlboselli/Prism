# Icon

SF Symbols in six sizes and twelve color variants, with animated, variable value, and tab bar versions.

@Metadata {
    @TitleHeading("Content")
}

## Overview

@TabNavigator {
    @Tab("Preview") {
        ![Icons in six sizes and eight color variants.](icon-preview)
    }

    @Tab("Usage") {
        ```swift
        PDSIcon(systemName: "heart.fill", size: .medium, variant: .accent)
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

``PDSIcon`` draws one SF Symbol with a Prism size and a Prism color. Use it instead of a bare `Image(systemName:)` so symbols share the same sizes, weights, and colors.

Symbol effects are added with `pdsSymbolEffect(_:isActive:)`:

```swift
PDSIcon(systemName: "bell.fill", size: .xLarge)
    .pdsSymbolEffect(.bounce, isActive: hasNewAlert)
```

## API

### PDSIcon

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `systemName` | `String` | Required | The SF Symbol name |
| `size` | ``PDSIconSize`` | `.large` | Point size and default weight |
| `variant` | ``PDSIconVariant`` | `.primary` | Color |
| `renderingMode` | ``PDSSymbolRenderingMode`` | `.monochrome` | How symbol layers are colored |
| `weight` | `Font.Weight?` | `nil` | Overrides the weight that comes with `size` |
| `variableValue` | `Double?` | `nil` | Fill level from 0 to 1 for variable symbols |
| `paletteColors` | `[Color]?` | `nil` | Not used in this version. Use `PDSIcon.palette(_:size:colors:)` |

Three static functions return a symbol with custom coloring: `PDSIcon.palette(_:size:colors:)`, `PDSIcon.hierarchical(_:size:color:)`, and `PDSIcon.multicolor(_:size:)`. Pass `palette` at least one color.

### Other views

| View | Init | What it does |
|---|---|---|
| ``PDSAnimatedIcon`` | `systemName`, `size`, `variant`, `renderingMode`, `weight`, `isActive`, `activeSymbolName`, `activeVariant` | Swaps to `activeSymbolName` while `isActive` is true, with a replace transition and a bounce |
| ``PDSVariableIcon`` | `systemName`, `value`, `size`, `variant`, `weight`, `animateChanges` | A hierarchical symbol filled to `value`. Changes animate unless `animateChanges` is false |
| ``PDSTabIcon`` | `systemName`, `filledSystemName`, `isSelected`, `size` | An outline symbol that becomes the filled one when selected |

### Symbol effects

`pdsSymbolEffect(_:isActive:)` applies ``SymbolEffectModifier``. `isActive` defaults to `true`.

| Effect | Behavior |
|---|---|
| `.none` | No effect |
| `.bounce`, `.wiggle`, `.rotate` | Plays once each time `isActive` changes |
| `.pulse`, `.variableColor`, `.breathe` | Repeats while `isActive` is true |
| `.scale` | Scaled up while `isActive` is true |

## Variants

| Variant | Token | Use it for |
|---|---|---|
| `.primary` | `Colors.iconPrimary` | Standard icons |
| `.secondary` | `Colors.iconSecondary` | Quieter icons |
| `.placeholder` | `Colors.iconPlaceholder` | Placeholder content |
| `.disabled` | `Colors.iconDisabled` | Icons in a disabled control |
| `.accent` | `Colors.accent` | Brand color |
| `.positive` | `Colors.positive` | Success |
| `.negative` | `Colors.negative` | Errors and destructive actions |
| `.warning` | `Colors.warning` | Warnings |
| `.primaryOnEmphasis` | `Colors.iconPrimaryOnEmphasis` | On a saturated color |
| `.secondaryOnEmphasis` | `Colors.iconSecondaryOnEmphasis` | Quieter, on a saturated color |
| `.primaryOnImage` | `Colors.iconPrimaryOnImage` | On a photo or video |
| `.secondaryOnImage` | `Colors.iconSecondaryOnImage` | Quieter, on a photo or video |

``PDSSymbolRenderingMode`` has four cases: `.monochrome`, `.hierarchical`, `.palette`, and `.multicolor`. With `.palette`, ``PDSIcon`` still applies one color, so use the static `palette` function for more than one.

## Sizes

| Size | Point size | Default weight |
|---|---|---|
| `.xSmall` | 12 pt | Medium |
| `.small` | 16 pt | Medium |
| `.medium` | 20 pt | Regular |
| `.large` | 24 pt | Regular |
| `.xLarge` | 32 pt | Light |
| `.display` | 48 pt | Light |

These values are set in ``PDSIconSize``. They are not the `IconSize` tokens, and some names differ in value. `IconSize.small` is 14 points and `PDSIconSize.small` is 16.

## States

- **Active.** ``PDSAnimatedIcon`` shows `activeSymbolName` and `activeVariant` while `isActive` is true. `activeVariant` applies only when `activeSymbolName` is also set.
- **Selected.** ``PDSTabIcon`` shows the filled symbol in semibold with `Colors.tabSelected`. Unselected is regular weight with `Colors.tabUnselected`.
- **Disabled.** The `.disabled` variant is a color only. It does not change behavior.

## Accessibility

**VoiceOver.** VoiceOver reads the label the system supplies for the symbol. Add `accessibilityLabel(_:)` when the icon carries meaning and `accessibilityHidden(true)` when it sits beside text that says the same thing.

**Dynamic Type.** Sizes are fixed point sizes set with `Font.system(size:)`. Icons do not scale with the user's text size.

**Appearance.** Every variant is a semantic token with a light and a dark value. `.multicolor` uses Apple's symbol colors, and the static `palette` and `hierarchical` functions use the colors you pass.

**Motion.** ``SymbolEffectModifier`` reads `accessibilityReduceMotion`. With Reduce Motion on, `.pulse`, `.variableColor`, and `.breathe` do not repeat.

## Tokens used

- Color: `Colors.iconPrimary`, `iconSecondary`, `iconPlaceholder`, `iconDisabled`, `iconPrimaryOnEmphasis`, `iconSecondaryOnEmphasis`, `iconPrimaryOnImage`, `iconSecondaryOnImage`, `accent`, `positive`, `negative`, `warning`, `tabSelected`, `tabUnselected`
- Motion: `Motion.moderate`

## Topics

### Views

- ``PDSIcon``
- ``PDSAnimatedIcon``
- ``PDSVariableIcon``
- ``PDSTabIcon``

### Options

- ``PDSIconSize``
- ``PDSIconVariant``
- ``PDSSymbolRenderingMode``
- ``PDSSymbolEffect``

### Modifier

- ``SymbolEffectModifier``
