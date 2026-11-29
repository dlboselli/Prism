# Sub Navigation Bar

A horizontally scrolling row of glass capsule items where one item is selected.

@Metadata {
    @TitleHeading("Navigation and input")
}

## Overview

@TabNavigator {
    @Tab("Preview") {
        ![Sub navigation bars: standard, with a callback, and scrollable.](subnavigationbar-preview)
    }

    @Tab("Usage") {
        ```swift
        @State private var selected = "all"

        PDSSubNavigationBar(
            items: [
                PDSSubNavItem(id: "all", title: "All"),
                PDSSubNavItem(id: "posts", title: "Posts", badge: 3),
                PDSSubNavItem(id: "videos", title: "Videos", icon: "play.rectangle")
            ],
            selectedId: $selected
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

Use a sub navigation bar to switch between sections of one screen, such as the tabs of a profile. The bar owns no state. You pass the items and a binding to the selected item's id.

Give every item a stable `id`. The default is a new UUID each time the item is created, so an item built inside `body` without an `id` gets a different id on every render and never matches `selectedId`.

The bar draws no background of its own. Each item sits on a Liquid Glass capsule. It scrolls when the items are wider than the container, but it does not scroll the selected item into view.

## API

Create a bar with `PDSSubNavigationBar(items:selectedId:context:onItemSelected:)`.

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `items` | `[PDSSubNavItem]` | Required | The items, in display order |
| `selectedId` | `Binding<String>` | Required | The id of the selected item. Tapping an item writes its id here |
| `context` | ``PDSSubNavContext`` | `.surface` | The background the bar sits on |
| `onItemSelected` | `((PDSSubNavItem) -> Void)?` | `nil` | Called after the binding is set, on every tap, including a tap on the item that is already selected |

For plain titles use `PDSSubNavigationBar(items:selectedIndex:context:onItemSelected:)`. It takes `[String]` and a `Binding<Int>`, and its callback receives the index.

```swift
PDSSubNavigationBar(items: ["All", "Posts", "Videos"], selectedIndex: $index)
```

### Item

``PDSSubNavItem`` is `Identifiable` and `Equatable`. Create one with `PDSSubNavItem(id:title:icon:badge:)`.

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `id` | `String` | `UUID().uuidString` | Identity, compared with `selectedId` |
| `title` | `String` | Required | The item text |
| `icon` | `String?` | `nil` | An SF Symbol name shown before the title |
| `badge` | `Int?` | `nil` | A count shown after the title. Hidden when `nil`, zero, or negative. The number is not capped |

## Contexts

| Context | Use it on | Selected item | Unselected item |
|---|---|---|---|
| `.surface` | Standard surfaces | Glass tinted with the accent color, white text | Plain glass, primary text |
| `.onImage` | A photo or video | Glass tinted white, near black text | Plain glass, white text |

## States

- **Selected.** The item whose `id` equals `selectedId` gets the tinted glass. The change is animated with `Motion.standard`.
- **Unselected.** Text on plain glass.

If `selectedId` matches no item, nothing is shown as selected. There is no disabled state for the bar or for a single item. The glass reacts to touch.

## Accessibility

**VoiceOver.** Each item is a `Button`, so it reads as its content followed by "button". The selected item also has the selected trait. A badge is read as its number.

**Dynamic Type.** The title uses `Typography.button3` and the badge uses `Typography.caption2`. Both scale. Item height comes from padding, not a fixed frame, so items grow with the text. The icon is a fixed 14 point system font and does not scale.

**Appearance.** `.surface` uses semantic tokens with light and dark values. `.onImage` uses fixed palette colors (`Colors.white`, `Colors.gray950`, `Colors.gray200`) that are the same in both appearances, because the media behind them does not change. The system draws the glass and adapts it to the appearance and to the Reduce Transparency and Increase Contrast settings.

**Motion.** The selection change animates colors over 0.2 seconds. Nothing moves or resizes.

**Touch target.** An item is about 32 points tall at the default text size.

## Tokens used

- Color: `Colors.accent`, `Colors.textPrimary`, `Colors.textPrimaryOnEmphasis`, `Colors.textPrimaryOnImage`, `Colors.backgroundSubtle`, `Colors.whiteAlpha20`, `Colors.white`, `Colors.gray950`, `Colors.gray200`
- Type: `Typography.button3`, `Typography.caption2`
- Spacing: `Spacing.xxxs`, `Spacing.xxsPlus`, `Spacing.xs`, `Spacing.md`
- Shape: `IconSize.small`
- Motion: `Motion.standard`

## Topics

### View

- ``PDSSubNavigationBar``

### Items and options

- ``PDSSubNavItem``
- ``PDSSubNavContext``
