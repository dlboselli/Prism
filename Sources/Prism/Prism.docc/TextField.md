# Text Field

A labeled text input with help and error text, plus a password field and a search field.

@Metadata {
    @TitleHeading("Navigation and input")
}

## Overview

@TabNavigator {
    @Tab("Preview") {
        ![Text fields for email, a password with help text, a username with an error, and search.](textfield-preview)
    }

    @Tab("Usage") {
        ```swift
        @State private var email = ""

        PDSTextField(
            label: "Email",
            placeholder: "you@example.com",
            text: $email,
            helpText: "Used to sign in"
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

``PDSTextField`` wraps the system `TextField` (or `SecureField`) in a bordered container with an optional label above and help or error text below.

The file also declares ``PDSPasswordField``, which adds a show and hide button, and ``PDSSearchField``, a capsule field with a clear button. The fields do not validate input. Set `errorText` yourself when a value is wrong.

## API

### Text field

Create one with `PDSTextField(label:placeholder:text:helpText:errorText:leadingIcon:trailingIcon:isSecure:isDisabled:submitLabel:onTrailingTap:onSubmit:)`. Only `text` is required.

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `label` | `String?` | `nil` | Text above the field |
| `placeholder` | `String` | `""` | Placeholder inside the field |
| `text` | `Binding<String>` | Required | The value being edited |
| `helpText` | `String?` | `nil` | Caption below the field. Hidden while `errorText` is set |
| `errorText` | `String?` | `nil` | Error message below the field. Any value other than `nil` puts the field in the error state |
| `leadingIcon` | `String?` | `nil` | An SF Symbol name shown before the text |
| `trailingIcon` | `String?` | `nil` | An SF Symbol name shown after the text, as a button |
| `isSecure` | `Bool` | `false` | Uses `SecureField` when true |
| `isDisabled` | `Bool` | `false` | Blocks input and dims the whole component |
| `submitLabel` | `SubmitLabel` | `.done` | The return key label |
| `onTrailingTap` | `(() -> Void)?` | `nil` | Action for the trailing icon. The icon button is disabled when this is `nil` |
| `onSubmit` | `(() -> Void)?` | `nil` | Called when the user submits the field |

### Password field

`PDSPasswordField(label:placeholder:text:helpText:errorText:submitLabel:onSubmit:)` takes the same label, help, error, and submit parameters. `placeholder` defaults to `"Enter password"`. It starts hidden and has a trailing eye button that switches between `SecureField` and `TextField`. It has no icon parameters and no `isDisabled` parameter.

### Search field

`PDSSearchField(placeholder:text:submitLabel:onSubmit:)` is a capsule field with a magnifying glass. `placeholder` defaults to `"Search"` and `submitLabel` defaults to `.search`. A clear button appears while `text` is not empty and sets it to an empty string. It has no label, help, error, or focus styling.

### Styling your own field

`pdsTextFieldStyle(hasError:isFocused:)` applies ``PDSTextFieldStyle``: the same padding, 44 point minimum height, background, and border, to any view. `hasError` defaults to `false`. Pass a `FocusState<Bool>.Binding` so the border can follow focus.

```swift
@FocusState private var isFocused: Bool

TextField("Notes", text: $notes)
    .focused($isFocused)
    .pdsTextFieldStyle(isFocused: $isFocused)
```

## States

These apply to ``PDSTextField`` and ``PDSPasswordField``.

- **Default.** Border in `Colors.textInputInactiveInnerBorder`, stroke width 1 pt.
- **Focused.** Border in `Colors.textInputActiveInnerBorder`, stroke width 2 pt.
- **Error.** Border, label, and trailing icon turn `Colors.negative`. The error text shows with an exclamation icon and replaces the help text. Error color wins over focus color.
- **Disabled.** ``PDSTextField`` only. The background changes to `Colors.backgroundSubtle`, input and the trailing button are blocked, and the whole component, label and help text included, drops to 60 percent opacity.

The stroke is centered on the edge of the field and then clipped to the same shape, so about half of the stroke width is visible.

## Accessibility

**VoiceOver.** The input is a system `TextField` or `SecureField`, and the placeholder string is its title, so pass a placeholder. The visible label, help text, and error text are read as separate text elements.

The password eye button is labeled "Show password" or "Hide password". Those strings are fixed English text.

**Dynamic Type.** The label uses `Typography.body3`, the input `Typography.body2`, and help and error text `Typography.caption1`. All scale. Field heights are minimums (44 pt, or 40 pt for the search field), so fields grow with the text. Icons are a fixed 16 point system font and do not scale.

**Appearance.** Every color is a semantic token with a light and a dark value. An error is shown by color, an icon, and text, so it does not depend on color alone.

**Motion.** None. Focus and error changes are not animated.

**Touch target.** ``PDSTextField`` and ``PDSPasswordField`` are at least 44 points tall. ``PDSSearchField`` is 40 points at the default text size. The icon buttons are the size of their 16 point symbol and have no added padding.

## Tokens used

- Color: `Colors.textPrimary`, `Colors.textSecondary`, `Colors.negative`, `Colors.iconSecondary`, `Colors.backgroundCard`, `Colors.backgroundSubtle`, `Colors.textInputActiveInnerBorder`, `Colors.textInputInactiveInnerBorder`, `Colors.textInputBarBackground`
- Type: `Typography.body2`, `Typography.body3`, `Typography.caption1`
- Spacing: `Spacing.xxsPlus`, `Spacing.xs`, `Spacing.sm`
- Shape: `CornerRadius.small`, `IconSize.medium`

## Topics

### Fields

- ``PDSTextField``
- ``PDSPasswordField``
- ``PDSSearchField``

### Style

- ``PDSTextFieldStyle``
