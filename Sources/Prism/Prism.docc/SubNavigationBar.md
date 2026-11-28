# Sub Navigation Bar

A horizontally scrolling row of capsule items where one item is selected.

## Overview

Use a sub navigation bar to switch between sections of one screen, such as the tabs of a profile. The bar owns no state. You pass the items and a binding to the selected item's id.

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

Give every item a stable `id`. The default is a new UUID each time the item is created, so an item built inside `body` without an `id` gets a different id on every render and never matches `selectedId`.

The bar draws no background of its own. It scrolls when the items are wider than the container, but it does not scroll the selected item into view.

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
| `.surface` | Standard surfaces | Tinted accent capsule, accent text | No background, primary text |
| `.onImage` | A photo or video | White capsule, near black text | No background, white text |

## States

- **Selected.** The item whose `id` equals `selectedId` gets the filled capsule. The change is animated with `Motion.standard`.
- **Unselected.** Text only, with a clear background.

If `selectedId` matches no item, nothing is shown as selected. There is no disabled state for the bar or for a single item, and no custom pressed feedback.

## Accessibility

**VoiceOver.** Each item is a `Button`, so it reads as its content followed by "button". The selected item also has the selected trait. Known gaps: the badge is read as a bare number with no description, and the icon is not hidden from VoiceOver, so a symbol's default description may be read along with the title. The bar is not marked as a tab list or given a label as a group.

**Dynamic Type.** The title uses `Typography.button3` and the badge uses `Typography.caption2`. Both scale. Item height comes from padding, not a fixed frame, so items grow with the text. The icon is a fixed 14 point system font and does not scale.

**Appearance.** `.surface` uses semantic tokens with light and dark values. `.onImage` uses fixed palette colors (`Colors.white`, `Colors.gray950`, `Colors.gray200`) that are the same in both appearances, because the media behind them does not change.

**Motion.** The selection change animates colors over 0.2 seconds. Nothing moves or resizes. The code does not check `accessibilityReduceMotion`.

**Touch target.** An item is about 32 points tall at the default text size, below the 44 point minimum that Apple recommends. The 8 points of padding above and below the row are not part of the tap area.

## Tokens used

- Color: `Colors.Button.primarySubtleBackground`, `Colors.Button.primarySubtleText`, `Colors.textPrimary`, `Colors.textPrimaryOnImage`, `Colors.accentSubtle`, `Colors.backgroundCard`, `Colors.white`, `Colors.gray950`, `Colors.gray200`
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
