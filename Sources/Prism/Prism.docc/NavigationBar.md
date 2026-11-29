# Navigation Bar

A top bar with a title, leading and trailing icon actions, and ready made versions for a text title, search, and a profile.

@Metadata {
    @TitleHeading("Navigation and input")
}

## Overview

@TabNavigator {
    @Tab("Preview") {
        ![Navigation bars: standard, with a subtitle, with badges, and a search bar.](navigationbar-preview)
    }

    @Tab("Usage") {
        ```swift
        PDSSimpleNavigationBar(
            title: "Messages",
            trailingActions: [
                PDSNavigationAction(icon: "square.and.pencil", accessibilityLabel: "Compose") {
                    compose()
                }
            ],
            onBack: { dismiss() }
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

These bars are plain SwiftUI views. They do not configure the system navigation bar, so you place them at the top of your own layout and handle back navigation in `onBack`. A bar has no background. Its buttons float on Liquid Glass, with the buttons on each side grouped into one capsule.

Most screens use ``PDSSimpleNavigationBar``, which takes a string title and arrays of actions.

The `pdsNavigationBar(title:subtitle:style:showBackButton:leadingActions:trailingActions:onBack:)` modifier places the same bar over the top of any view. The view's content scrolls beneath the bar, and the system softens it under the bar's edge.

```swift
MessageList()
    .pdsNavigationBar(title: "Messages", onBack: { dismiss() })
```

Use ``PDSNavigationBar`` directly when the title or either side needs custom content.

## API

### PDSSimpleNavigationBar

`PDSSimpleNavigationBar(title:subtitle:style:context:showBackButton:leadingActions:trailingActions:onBack:)`

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `title` | `String` | required | Title text, one line |
| `subtitle` | `String?` | `nil` | A caption line under the title, one line |
| `style` | ``PDSNavigationBarStyle`` | `.standard` | Height, and whether the buttons sit on glass |
| `context` | ``PDSNavigationBarContext`` | `.surface` | Title, subtitle, and icon colors |
| `showBackButton` | `Bool` | `true` | Shows a `chevron.left` button before the leading actions |
| `leadingActions` | `[PDSNavigationAction]` | `[]` | Icon buttons after the back button |
| `trailingActions` | `[PDSNavigationAction]` | `[]` | Icon buttons at the trailing edge |
| `onBack` | `(() -> Void)?` | `nil` | Called when the back button is tapped |

The modifier takes the same parameters except `context`, which stays `.surface`.

### PDSNavigationBar

`PDSNavigationBar(style:context:title:leading:trailing:)` is generic over three view builders.

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `style` | ``PDSNavigationBarStyle`` | `.standard` | Height, and whether the buttons sit on glass |
| `context` | ``PDSNavigationBarContext`` | `.surface` | Foreground color applied to the title content |
| `title` | `() -> TitleContent` | required | Content placed between the two sides |
| `leading` | `() -> LeadingContent` | required | Content at the leading edge, at least 44 points wide |
| `trailing` | `() -> TrailingContent` | required | Content at the trailing edge, at least 44 points wide |

The title sits between two spacers, so it is centered in the space left between the sides. When the leading and trailing content have different widths, the title is not centered on the screen.

### PDSNavigationAction

`PDSNavigationAction(id:icon:badge:accessibilityLabel:action:)` describes one icon button.

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `id` | `String` | A new UUID string | Identity in the action list |
| `icon` | `String` | required | SF Symbol name |
| `badge` | ``PDSTabBadge``? | `nil` | A dot or count on the icon |
| `accessibilityLabel` | `String?` | `nil` | VoiceOver label. Falls back to the symbol name |
| `action` | `() -> Void` | required | Called on tap |

### NavBarIconButton

`NavBarIconButton(icon:badge:context:accessibilityLabel:action:)` is the 44 point icon button the bars use for every action. Use it inside the `leading` and `trailing` builders of ``PDSNavigationBar``, where it joins that side's glass capsule. On its own it sits on a glass circle. Here `accessibilityLabel` is a required `String`.

### PDSSearchNavigationBar

`PDSSearchNavigationBar(searchText:placeholder:context:showCancelButton:leadingActions:trailingActions:onCancel:onSubmit:)` is a 52 point bar with a glass capsule search field.

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `searchText` | `Binding<String>` | required | The field's text |
| `placeholder` | `String` | `"Search"` | Placeholder text |
| `context` | ``PDSNavigationBarContext`` | `.surface` | Icon color of the action buttons only |
| `showCancelButton` | `Bool` | `true` | Shows Cancel in place of the trailing actions while the field has focus |
| `leadingActions` | `[PDSNavigationAction]` | `[]` | Icon buttons before the field |
| `trailingActions` | `[PDSNavigationAction]` | `[]` | Icon buttons after the field |
| `onCancel` | `(() -> Void)?` | `nil` | Called after Cancel clears the text and drops focus |
| `onSubmit` | `(() -> Void)?` | `nil` | Called when the keyboard's search key is pressed |

### PDSProfileNavigationBar

`PDSProfileNavigationBar(title:subtitle:avatarImage:showBackButton:trailingActions:onBack:onAvatarTap:)` shows a 32 point avatar, a name, an optional subtitle, and a down chevron as one button in the title position. `avatarImage` is an `Image?` and falls back to a `person.circle.fill` symbol. `onAvatarTap` is called when that button is tapped. The bar always uses the `.standard` style and the `.surface` context.

## Variants

``PDSNavigationBarStyle``

| Style | Height | Buttons |
|---|---|---|
| `.standard` | 44 pt | On glass |
| `.transparent` | 44 pt | Bare icons, no glass |
| `.large` | 96 pt | On glass |

In ``PDSSimpleNavigationBar`` the `.large` style also changes the title from `Typography.headline4Emphasized` to `Typography.headline2`. The title stays centered in the taller bar.

``PDSNavigationBarContext``

| Context | Use it on | Title and icons | Subtitle |
|---|---|---|---|
| `.surface` | Standard surfaces | `Colors.textPrimary`, `Colors.iconPrimary` | `Colors.textSecondary` |
| `.onImage` | A photo or video | `Colors.textPrimaryOnImage`, `Colors.iconPrimaryOnImage` | `Colors.textSecondaryOnImage` |
| `.onEmphasis` | A saturated color | `Colors.textPrimaryOnEmphasis`, `Colors.iconPrimaryOnEmphasis` | `Colors.textSecondaryOnEmphasis` |

The context changes foreground colors only. Use `.onImage` or `.onEmphasis` when the bar sits over a photo or a saturated color.

``PDSTabBadge``

| Badge | Look |
|---|---|
| `.dot` | An 8 point `Colors.negative` circle |
| `.count(Int)` | A `Colors.negative` capsule with the number, shown as "99+" above 99. Hidden when the count is 0 or less |
| `.text(String)` | Not drawn by `NavBarIconButton` |

## States

- **Search focused.** While the field has focus and `showCancelButton` is true, a Cancel button replaces the trailing actions.
- **Search has text.** A clear button appears inside the field and empties the text when tapped.

Icon buttons have no disabled or selected state.

## Accessibility

**VoiceOver.** Each icon button reads its `accessibilityLabel` followed by "button". Pass a label for every ``PDSNavigationAction``. The back button's label is the fixed English string "Back". The search field is a standard `TextField` and Cancel is a standard text button.

**Dynamic Type.** Titles and subtitles use type styles anchored to system text styles, so the text scales. The row height is fixed at 44 points, 96 points for `.large`, and 52 points for the search bar. Icons and the count badge use fixed point sizes.

**Appearance.** Text and icon colors are semantic tokens with light and dark values. The system draws the glass and adapts it to the appearance and to the Reduce Transparency and Increase Contrast settings. The count badge text is white.

**Motion.** ``PDSSearchNavigationBar`` animates the Cancel button with `Motion.standard`. It reads `accessibilityReduceMotion` and uses a fade in place of the slide from the trailing edge when Reduce Motion is on. `NavBarIconButton` plays a bounce symbol effect on every tap.

**Touch target.** Every icon button has a 44 by 44 point frame.

## Tokens used

- Color: `Colors.negative`, `Colors.textAccent`, `Colors.textPrimary`, `Colors.textSecondary`, `Colors.iconPrimary`, `Colors.iconSecondary`, and the `OnImage` and `OnEmphasis` forms of the text and icon colors
- Type: `Typography.headline2`, `Typography.headline4Emphasized`, `Typography.body2`, `Typography.button2`, `Typography.caption1`, `Typography.caption2`, `PDSTextScale.content`
- Spacing: `Spacing.xxxs`, `Spacing.xxs`, `Spacing.xs`, `Spacing.sm`, `Spacing.md`
- Shape: `IconSize.xxSmall`, `IconSize.xSmall`, `IconSize.medium`, `IconSize.large`
- Motion: `Motion.standard`

## Topics

### Bars

- ``PDSNavigationBar``
- ``PDSSimpleNavigationBar``
- ``PDSSearchNavigationBar``
- ``PDSProfileNavigationBar``

### Actions

- ``PDSNavigationAction``
- ``NavBarIconButton``

### Options

- ``PDSNavigationBarStyle``
- ``PDSNavigationBarContext``
- ``PDSTabBadge``
