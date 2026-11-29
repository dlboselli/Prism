# Button

Text buttons in seven variants, three contexts, and three sizes.

@Metadata {
    @TitleHeading("Actions")
}

## Overview

@TabNavigator {
    @Tab("Preview") {
        ![Four buttons stacked: primary, primary subtle, secondary, and destructive.](button-variants)
    }

    @Tab("Usage") {
        ```swift
        Button("Save") { save() }
            .pdsButton()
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

A Prism button is a SwiftUI `Button` with a style applied. You keep the system button, its action, its role, and its accessibility behavior, and Prism supplies the look.

Use one primary button for the main action in a view. Give every other action a quieter variant so the main one stays obvious.

## API

Apply the style with `pdsButton(variant:context:size:width:icon:iconPosition:isEnabled:)`. Every parameter has a default, so `pdsButton()` is a medium primary button on a standard surface.

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `variant` | ``PDSButtonVariant`` | `.primary` | Visual weight and meaning |
| `context` | ``PDSButtonContext`` | `.surface` | The background the button sits on |
| `size` | ``PDSButtonSize`` | `.medium` | Height and type size |
| `width` | ``PDSButtonWidth`` | `.flexible` | Hug the label or fill the container |
| `icon` | `String?` | `nil` | An SF Symbol name shown beside the label |
| `iconPosition` | ``PDSButtonIconPosition`` | `.leading` | Which side the icon sits on |
| `isEnabled` | `Bool` | `true` | Disabled colors and behavior when false |

Shorthand modifiers cover the common cases: `pdsPrimaryButton(size:isEnabled:)`, `pdsPrimarySubtleButton(size:isEnabled:)`, `pdsSecondaryButton(size:isEnabled:)`, `pdsDestructiveButton(size:isEnabled:)`, `pdsLargeButton(_:isEnabled:)`, and `pdsSmallButton(_:isEnabled:)`.

For a round, icon-only button use `pdsCircularButton(variant:context:size:isEnabled:)`, which applies ``PDSIconOnlyButtonStyle``. A round button floats over content, so it sits on Liquid Glass tinted with the variant's color. The secondary variant is plain glass.

## Variants

| Variant | Look | Use it for |
|---|---|---|
| `.primary` | Filled accent | The main action in a view |
| `.primarySubtle` | Tinted accent, accent text | A second action related to the main one |
| `.secondary` | Neutral gray | Actions that need no emphasis |
| `.destructive` | Filled red | Removing something, or anything that cannot be undone |
| `.destructiveSubtle` | Tinted red, red text | A destructive action beside a stronger one |
| `.warning` | Filled warning color | An action that needs care but is recoverable |
| `.warningSubtle` | Tinted warning color | A cautionary action beside a stronger one |

```swift
HStack(spacing: Spacing.xs) {
    Button("Cancel") { dismiss() }
        .pdsButton(variant: .secondary, width: .fullWidth)

    Button("Delete", role: .destructive) { delete() }
        .pdsButton(variant: .destructive, width: .fullWidth)
}
```

## Contexts

The context swaps the color set so a button stays legible on its background.

@Row {
    @Column {
        ![Primary and secondary buttons on an accent colored card.](button-on-emphasis)
    }

    @Column {
        ![Primary and secondary buttons on a photo.](button-on-image)
    }
}

| Context | Background | Applies to |
|---|---|---|
| `.surface` | Standard surfaces and cards | Every variant |
| `.onEmphasis` | A saturated color, such as an accent card | Primary, primary subtle, secondary |
| `.onImage` | A photo or video | Primary, primary subtle, secondary |

Destructive and warning variants use the same colors in every context.

## Sizes

| Size | Minimum height | Type style | Horizontal padding |
|---|---|---|---|
| `.large` | 40 pt | `Typography.button1`, 17 pt | 20 pt |
| `.medium` | 36 pt | `Typography.button2`, 15 pt | 16 pt |
| `.small` | 28 pt | `Typography.button3`, 13 pt | 12 pt |

## States

- **Pressed.** The background steps to its pressed color and the button scales to 98 percent, using `Motion.quick`.
- **Disabled.** `isEnabled: false` switches to `Colors.textDisabled` on the disabled background and applies `disabled(true)`, so the action cannot fire.

Loading is not built in. Swap the label for a progress view and pass `isEnabled: false` while work is in flight.

## Accessibility

**VoiceOver.** The label and the button trait come from the `Button` you style, so a button reads as its title followed by "button". The optional icon is decorative and hidden from VoiceOver. A disabled button reads as "dimmed". For a circular button, whose label is only a symbol, add `accessibilityLabel(_:)` yourself.

**Dynamic Type.** The type styles are anchored to system text styles and scale with the user's setting. Heights are minimums, so a button grows taller as its text grows.

**Appearance.** Every color is a semantic token with a light and a dark value. Use `context` when a button sits on color or media, where the surface colors would lose contrast.

**Motion.** Feedback on press is a color change and a two percent scale over 0.15 seconds. There is no looping or decorative animation.

**Touch target.** Medium and small buttons are meant for rows and cards that supply the rest of the touch target. For a standalone action use `.large` with `.fullWidth`, and leave at least `Spacing.xs` between neighboring buttons.

## Tokens used

- Color: `Colors.Button`, `Colors.textDisabled`
- Type: `Typography.button1`, `button2`, `button3`
- Shape: `CornerRadius.button`
- Motion: `Motion.quick`

## Topics

### Style

- ``PDSButtonStyle``
- ``PDSIconOnlyButtonStyle``

### Options

- ``PDSButtonVariant``
- ``PDSButtonContext``
- ``PDSButtonSize``
- ``PDSButtonWidth``
- ``PDSButtonIconPosition``
