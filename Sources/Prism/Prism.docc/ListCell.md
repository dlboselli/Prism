# List Cell

Rows for settings screens and lists: a composable base cell, ten ready-made cells, accessories, and a group container.

## Overview

Use a ready-made cell when one fits, and wrap related cells in ``PDSCellGroup`` to get the rounded card shape.

```swift
PDSCellGroup {
    PDSNavigationCell(title: "Privacy") { showPrivacy() }
    PDSToggleCell(title: "Notifications", isOn: $notificationsOn)
    PDSDetailCell(title: "Version", detail: "2.4.1")
}
```

Build your own row with ``PDSCell``, which takes a title, an optional subtitle, and a view on each side.

```swift
PDSCell("Messages", subtitle: "3 unread") {
    PDSCellIcon(systemName: "message.fill", color: Colors.accent)
} trailing: {
    PDSCellBadge(count: 3)
} action: {
    showMessages()
}
```

## API

### PDSCell

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| first, unlabeled | `String` | Required | The title |
| `subtitle` | `String?` | `nil` | A second line under the title |
| `titleColor` | `Color` | `Colors.textPrimary` | Title color |
| `subtitleColor` | `Color` | `Colors.textSecondary` | Subtitle color |
| `configuration` | ``PDSCellConfiguration`` | `.default` | Padding, spacing, and background |
| `leading` | View builder | Required | The view before the text |
| `trailing` | View builder | Required | The view after the text |
| `action` | `(() -> Void)?` | `nil` | Makes the whole cell a button when set |

Three shorter inits leave out one or both accessories: `PDSCell(_:subtitle:action:)`, `PDSCell(_:subtitle:trailing:action:)`, and `PDSCell(_:subtitle:configuration:leading:action:)`. A single unlabeled trailing closure is the trailing accessory. For a leading accessory alone, write the label: `PDSCell("Language", leading: { PDSCellIcon(systemName: "globe") })`.

### PDSCellConfiguration

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `horizontalPadding` | `CGFloat` | `Spacing.cellHorizontal` | Left and right padding |
| `verticalPadding` | `CGFloat` | `Spacing.cellVertical` | Top and bottom padding |
| `contentSpacing` | `CGFloat` | `Spacing.sm` | Gap between accessories and text |
| `showDivider` | `Bool` | `true` | Stored but not read. No divider is drawn |
| `dividerLeadingInset` | `CGFloat` | `16` | Stored but not read |
| `backgroundColor` | `Color` | `Colors.backgroundCardMuted` | Resting background |
| `pressedBackgroundColor` | `Color` | `Colors.backgroundSubtle` | Background while pressed |

The presets `.default`, `.withIcon`, and `.withAvatar` differ only in `dividerLeadingInset`, so they currently look the same.

### Ready-made cells

Every cell takes `title`. All except ``PDSDetailCell`` take `subtitle`, and all except ``PDSAvatarCell`` take `leadingIcon`.

| Cell | Trailing content | Its own parameters |
|---|---|---|
| ``PDSNavigationCell`` | Chevron | `leadingIconColor`, `action` |
| ``PDSToggleCell`` | Switch | `leadingIconColor`, `isOn`, `isEnabled` |
| ``PDSCheckmarkCell`` | Checkmark when selected | `leadingIconColor`, `isSelected` (a binding, toggled on tap) |
| ``PDSRadioCell`` | Radio circle | `leadingIconColor`, `isSelected`, `action` |
| ``PDSStatusCell`` | Optional chevron | `leadingIconColor`, `status`, `showChevron`, `action`. A colored dot sits before the subtitle, which defaults to the status name |
| ``PDSBadgeCell`` | Count badge, optional chevron | `leadingIconColor`, `count`, `badgeVariant`, `showChevron`, `action` |
| ``PDSAvatarCell`` | Optional chevron | `avatarURL`, `avatarImage`, `avatarInitials`, `avatarBadge`, `avatarSize`, `showChevron`, `action` |
| ``PDSDetailCell`` | Detail text, optional chevron | `detail`, `leadingIconColor`, `showChevron`, `action` |
| ``PDSDestructiveCell`` | None | `action`. Title and icon use `Colors.negative` |
| ``PDSActionCell`` | Small Prism button | `leadingIconColor`, `actionTitle`, `actionVariant`, `onAction`, `onCellTap` |

### Accessories

| View | What it draws |
|---|---|
| ``PDSCellChevron`` | A 14 point `chevron.right` |
| ``PDSCellCheckmark`` | A 16 point checkmark when `isSelected` is true, otherwise nothing |
| ``PDSCellRadio`` | A 22 point circle, filled when `isSelected` is true |
| ``PDSCellStatusDot`` | An 8 point dot in the status color |
| ``PDSCellIcon`` | A symbol on a 36 point rounded tile |
| ``PDSCellBadge`` | A small count badge |

### Group and swipe

``PDSCellGroup`` takes `cornerRadius` (default `CornerRadius.card`) and a content builder. It stacks cells with no spacing and clips them. It draws no dividers and no background.

``PDSSwipeableCell`` takes `leadingActions`, `trailingActions`, and a content builder, and each ``PDSSwipeAction`` has `title`, `icon`, `tint`, and `action`. It uses SwiftUI `swipeActions`, which only work on rows inside a `List`. An edge with exactly one action allows a full swipe.

## Variants

``PDSStatusType`` sets the dot color and the default subtitle of a status cell.

| Status | Color | Label |
|---|---|---|
| `.online` | `Colors.positive` | "Online" |
| `.away` | `Colors.warning` | "Away" |
| `.busy` | `Colors.negative` | "Busy" |
| `.offline` | `Colors.gray400` | "Offline" |

## States

- **Pressed.** Cells with an action use ``PDSCellButtonStyle``, which switches to the pressed background with `Motion.instant`.
- **Selected.** ``PDSCheckmarkCell`` shows a checkmark and ``PDSRadioCell`` fills its circle.
- **On and off.** ``PDSToggleCell`` shows a switch bound to `isOn`.
- **Disabled.** Only ``PDSToggleCell`` has `isEnabled`. When false, the text uses `Colors.textDisabled` and the switch stops responding.

There is no loading state.

## Accessibility

**VoiceOver.** A cell with an action is a button whose label is the title.

- ``PDSCell``, ``PDSAvatarCell``, and ``PDSDestructiveCell`` put the subtitle in the hint.
- ``PDSDetailCell`` reads the detail as its value, ``PDSStatusCell`` reads the status name, and ``PDSBadgeCell`` reads the count followed by "items".
- ``PDSCheckmarkCell`` and ``PDSRadioCell`` read "Selected" or "Not selected" and add the selected trait.
- ``PDSToggleCell`` is one combined element with the value "On" or "Off". Its hint is the subtitle, or "Double tap to toggle" when there is none.

Known gaps: because the label is replaced by the title, the subtitle of a checkmark, radio, status, or badge cell is not read, and neither is a custom trailing accessory in ``PDSCell``. When an optional `action` is left as `nil`, the cell is not grouped, so its texts are separate elements. ``PDSCellStatusDot`` has no label, so a status cell with a custom subtitle and no action shows status by color alone. ``PDSCellChevron`` and ``PDSCellCheckmark`` are not hidden from VoiceOver. The `onCellTap` of ``PDSActionCell`` is a tap gesture with no button trait. All spoken strings are fixed English.

**Dynamic Type.** Titles use `Typography.headline4` and subtitles and details use `Typography.caption2`. Both scale. Cell height comes from padding, not a fixed height, so cells grow with the text. Accessories are fixed sizes and do not scale.

**Appearance.** Colors are semantic tokens, with two exceptions. The offline dot uses the palette color `Colors.gray400` in both appearances. ``PDSCell`` rests on `Colors.backgroundCardMuted` while the ready-made cells rest on `Colors.backgroundCard`, so a group that mixes them shows two backgrounds.

**Motion.** The only animation is the pressed background change over 0.1 seconds. It is a color change with no movement. It does not check `accessibilityReduceMotion`.

**Touch target.** A title-only cell is a little under 44 points tall at the default text size. A cell with a subtitle or a leading icon is taller.

## Tokens used

- Color: `Colors.textPrimary`, `textSecondary`, `textDisabled`, `iconSecondary`, `accent`, `positive`, `warning`, `negative`, `gray400`, `backgroundCard`, `backgroundCardMuted`, `backgroundSubtle`
- Type: `Typography.headline4`, `Typography.caption2`, `PDSTextScale.compact`
- Spacing: `Spacing.cellHorizontal`, `cellVertical`, `sm`, `xxs`, `xxsPlus`
- Shape: `CornerRadius.card`, `CornerRadius.button`, `IconSize.small`, `IconSize.medium`
- Motion: `Motion.instant`

## Topics

### Base cell

- ``PDSCell``
- ``PDSCellConfiguration``
- ``PDSCellButtonStyle``
- ``PDSCellGroup``

### Ready-made cells

- ``PDSNavigationCell``
- ``PDSToggleCell``
- ``PDSCheckmarkCell``
- ``PDSRadioCell``
- ``PDSStatusCell``
- ``PDSBadgeCell``
- ``PDSAvatarCell``
- ``PDSDetailCell``
- ``PDSDestructiveCell``
- ``PDSActionCell``

### Accessories

- ``PDSCellChevron``
- ``PDSCellCheckmark``
- ``PDSCellRadio``
- ``PDSCellStatusDot``
- ``PDSCellIcon``
- ``PDSCellBadge``

### Swipe actions

- ``PDSSwipeableCell``
- ``PDSSwipeAction``

### Options

- ``PDSStatusType``
