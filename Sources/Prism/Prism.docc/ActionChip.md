# Action Chip

Pill-shaped button styles for filters, removable tags, authors, and emoji reactions.

@Metadata {
    @TitleHeading("Actions")
}

## Overview

@TabNavigator {
    @Tab("Preview") {
        ![Action chips in four styles: plain, with icons, dismissible, and emoji reactions.](actionchip-preview)
    }

    @Tab("Usage") {
        ```swift
        Button("Photos") { filter = .photos }
            .pdsActionChip(isSelected: filter == .photos)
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

An action chip is a SwiftUI `Button` with a chip style applied. The button keeps its action and its label, and Prism supplies the capsule shape, the colors, and the press feedback.

A chip does not store selection. Keep the selected value in your own state and pass `isSelected` each time the view updates.

## API

Apply the standard style with `pdsActionChip(isSelected:icon:context:)`, which uses ``PDSActionChipStyle``.

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `isSelected` | `Bool` | `false` | Filled selected look with no border |
| `icon` | `String?` | `nil` | An SF Symbol name shown before the label |
| `context` | ``PDSActionChipContext`` | `.standard` | The background the chip sits on |

Three more modifiers apply the other styles in the file.

| Modifier | Style | Parameters | What it adds |
|---|---|---|---|
| `pdsDismissibleChip()` | ``PDSDismissibleChipStyle`` | None | A trailing `xmark` symbol on a filled chip |
| `pdsAuthorChip(actorURL:avatarInitials:isSelected:)` | ``PDSAuthorChipStyle`` | `actorURL: URL? = nil`, `avatarInitials: String? = nil`, `isSelected: Bool = false` | A 24 pt ``PDSAvatar`` before the label |
| `pdsEmojiChip(count:isSelected:)` | ``PDSEmojiChipStyle`` | `count: Int? = nil`, `isSelected: Bool = false` | A count after the label when it is above zero |

A dismissible chip is one button. The `xmark` is part of the label and is not a separate control, so the button's action is the removal.

An author chip uses `actorURL` for its avatar when it is set, then `avatarInitials`, then the placeholder avatar.

```swift
Button("San Francisco") { removeTag() }
    .pdsDismissibleChip()

Button("Jane Smith") { showAuthor() }
    .pdsAuthorChip(avatarInitials: "JS")

Button("👍") { toggleReaction() }
    .pdsEmojiChip(count: 12, isSelected: true)
```

## Contexts

Only ``PDSActionChipStyle`` takes a context. The other three styles are drawn for standard surfaces.

| Context | Background | Unselected border | Selected fill |
|---|---|---|---|
| `.standard` | Standard surfaces and cards | `Colors.borderStrong` | `Colors.accentSubtle` in light, white in dark |
| `.onEmphasis` | A saturated color | White at 50 percent | White |
| `.onImage` | A photo or video | White at 50 percent | White |

## States

- **Pressed.** The chip scales to 96 percent (95 percent for the emoji chip) using `Motion.quick`. Unselected text steps from the secondary to the primary text color and the background takes a faint fill. Selected fills drop to 70 or 85 percent opacity. An unselected emoji chip has no color change when pressed.
- **Selected.** The border is removed and the chip is filled. In light appearance the fill is `Colors.accentSubtle` with `Colors.textAccent` text. In dark appearance the fill is white with `Colors.gray950` text.
- **Disabled.** A chip with `disabled(true)` stops responding. Its look stays the same.

## Accessibility

**VoiceOver.** The label and the button trait come from the `Button` you style. The dismissible chip hides its `xmark` and adds the hint "Removes this item".

- Add `accessibilityAddTraits(.isSelected)` to a selected chip.
- An emoji chip's label is the emoji itself. Add `accessibilityLabel(_:)` if the reaction needs a clearer name.

**Dynamic Type.** Labels use `Typography.button3` and counts use `Typography.caption1` or `button3`, which scale with the user's setting. Chip height comes from padding around the text, so nothing clips. Icons, the 24 pt avatar, and the emoji glyph (a fixed 16 pt system font) do not scale.

**Appearance.** Standard chips use semantic tokens. The selected look in dark appearance uses the primitives `Colors.white` and `Colors.gray950`. The `.onEmphasis` and `.onImage` contexts use white-based colors in both appearances.

**Motion.** Press feedback is a color change and a four or five percent scale over 0.15 seconds.

**Touch target.** A chip is about 32 points tall at the default text size. Leave at least `Spacing.xs` between chips in a row.

## Tokens used

- Color: `Colors.borderStrong`, `textPrimary`, `textSecondary`, `textAccent`, `accentSubtle`, `backgroundSubtle`, `textPrimaryOnEmphasis`, `textSecondaryOnEmphasis`, `textPrimaryOnImage`, `textSecondaryOnImage`, `white`, `gray950`
- Type: `Typography.button3`, `caption1`
- Spacing: `Spacing.xxs`, `xxsPlus`, `xs`, `xsPlus`, `smPlus`
- Icon size: `IconSize.xxSmall`, `small`, `medium`
- Motion: `Motion.quick`

## Topics

### Styles

- ``PDSActionChipStyle``
- ``PDSDismissibleChipStyle``
- ``PDSAuthorChipStyle``
- ``PDSEmojiChipStyle``

### Options

- ``PDSActionChipContext``
