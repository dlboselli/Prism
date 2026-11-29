# Select Menu

A styled field that opens a system menu, with related wrappers for pickers, action sheets, and multi-select lists.

@Metadata {
    @TitleHeading("Actions")
}

## Overview

@TabNavigator {
    @Tab("Preview") {
        ![Select menus: a native menu, and picker styles that include a segmented control.](selectmenu-preview)
    }

    @Tab("Usage") {
        ```swift
        @State private var sortOrder = "Newest"

        PDSSelectMenu(label: "Sort by", displayValue: sortOrder) {
            Button("Newest") { sortOrder = "Newest" }
            Button("Most liked") { sortOrder = "Most liked" }
        }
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

``PDSSelectMenu`` wraps a SwiftUI `Menu`. Prism draws the field, the label above it, and the help or error text below it. The system draws the menu itself. The view does not store a selection. You pass the text to show as `displayValue` and update it from the menu's buttons.

The same file has three more pieces. ``PDSPicker`` wraps a system `Picker` bound to a value. The `pdsActionSheetSelection(title:options:selection:isPresented:optionLabel:)` modifier presents the options in a confirmation dialog. ``PDSMultiSelectList`` is a list of checkbox rows bound to a set of IDs.

## API

### PDSSelectMenu

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `label` | `String?` | `nil` | Text above the field |
| `displayValue` | `String` | required | Text inside the field |
| `helpText` | `String?` | `nil` | Text below the field |
| `errorText` | `String?` | `nil` | An error message below the field. Replaces `helpText` and turns on the error look |
| `isDisabled` | `Bool` | `false` | Disables the menu and dims the whole view |
| `content` | `() -> Content` | required | The menu items, as a view builder |

There is no placeholder parameter. An empty `displayValue` leaves the field blank.

### PDSPicker

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `label` | `String?` | `nil` | Text above the picker. Also passed to the system `Picker` as its title |
| `selection` | `Binding<SelectionValue>` | required | The selected value |
| `style` | ``PDSPicker/PickerDisplayStyle`` | `.menu` | Which system picker style to use |
| `content` | `() -> Content` | required | The options, as a view builder with tagged views |

### pdsActionSheetSelection

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `title` | `String` | required | The dialog title, always visible |
| `options` | `[T]` | required | One dialog button per option |
| `selection` | `Binding<T?>` | required | Set to the option that was tapped |
| `isPresented` | `Binding<Bool>` | required | Shows and hides the dialog |
| `optionLabel` | `(T) -> String` | required | The button title for an option |

`T` must be `Identifiable` and `Hashable`. The dialog adds a "Cancel" button. The modifier applies ``PDSActionSheetSelection``.

### PDSMultiSelectList

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `options` | `[T]` | required | One row per option |
| `selections` | `Binding<Set<T.ID>>` | required | The IDs of the checked rows |
| `optionLabel` | `(T) -> String` | required | The row title |
| `optionSubtitle` | `((T) -> String)?` | `nil` | A second line under the title |

Tapping a row adds its ID to the set or removes it. Rows are divided by a 1 pt `Colors.separator` line inset by `Spacing.xl`. The list does not scroll on its own.

## Variants

``PDSPicker/PickerDisplayStyle`` maps to the system picker styles. All four apply `Colors.accent` as the tint.

| Style | System picker style |
|---|---|
| `.menu` | `.menu`, a pop-up menu |
| `.segmented` | `.segmented`, a segmented control |
| `.wheel` | `.wheel`, a scrolling wheel |
| `.inline` | `.inline`, the options listed in place |

## States

- **Error.** When `errorText` is set on ``PDSSelectMenu``, the label and the field border use `Colors.negative`, and the message appears below with an `exclamationmark.circle.fill` icon.
- **Disabled.** `isDisabled: true` applies `disabled(true)` to the menu and sets the whole view to 50 percent opacity.
- **Empty.** An empty `displayValue` draws an empty field. The code picks `Colors.textPlaceholder` in this case, but there is no text for it to color.
- **Selected.** A checked row in ``PDSMultiSelectList`` fills its checkbox with `Colors.accent` and shows a white checkmark.

``PDSSelectMenu`` has no custom pressed or open state. The system `Menu` supplies its own.

## Accessibility

**VoiceOver.**

- ``PDSSelectMenu``: the menu is a system `Menu`, and its spoken label is the content of the field, which is `displayValue`. The chevron is hidden from VoiceOver. The `label`, help, and error text are read as text.
- ``PDSPicker``: accessibility comes from the system `Picker`, which receives `label` as its title. The same label is also drawn as text above the picker.
- ``PDSMultiSelectList``: each row is one button that combines its title and subtitle, with the selected trait when checked.
- The action sheet is a system confirmation dialog.

**Dynamic Type.** All text uses `Typography` styles and scales. The field height is a 44 pt minimum, so it grows with its text. Multi-select rows have no fixed height. The 20 pt checkbox and its 11 pt checkmark are fixed sizes, as are the chevron and the error icon.

**Appearance.** Colors are semantic tokens with light and dark values. The checkmark in a checked row is white on `Colors.accent`. The error state uses color, an icon, and text together, so it does not depend on color alone.

**Motion.** The file adds no animation. Menus, pickers, and dialogs use the system transitions.

**Touch target.** The select field is at least 44 pt tall. A multi-select row is `Spacing.sm` of padding above and below its text, which comes to 44 pt for a single line at the default text size.

## Tokens used

- Color: `Colors.textPrimary`, `Colors.textSecondary`, `Colors.textPlaceholder`, `Colors.iconSecondary`, `Colors.negative`, `Colors.accent`, `Colors.backgroundCard`, `Colors.textInputInactiveInnerBorder`, `Colors.separator`
- Type: `Typography.body2`, `Typography.body3`, `Typography.caption1`, `Typography.caption2`
- Spacing: `Spacing.xxs`, `Spacing.xxsPlus`, `Spacing.sm`, `Spacing.xl`
- Shape: `CornerRadius.small`, `CornerRadius.xSmall`
- Icon size: `IconSize.xSmall`

## Topics

### Views

- ``PDSSelectMenu``
- ``PDSPicker``
- ``PDSMultiSelectList``

### Options

- ``PDSPicker/PickerDisplayStyle``

### Modifiers

- ``PDSActionSheetSelection``
