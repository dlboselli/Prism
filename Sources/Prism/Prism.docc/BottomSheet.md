# Bottom Sheet

A modifier that presents the system sheet with Prism's corner radius, background, detents, and an optional header.

## Overview

A Prism bottom sheet is SwiftUI's `sheet(isPresented:onDismiss:content:)` with presentation settings applied. Dragging, dimming, and dismissal are the system's. Prism supplies the 28 point corner radius, the background color, the detents, and a header with a title and a close button when you ask for them.

```swift
FeedView()
    .pdsBottomSheet(
        isPresented: $showFilters,
        showCloseButton: true,
        title: "Filters"
    ) {
        FilterList()
    }
```

The modifier adds no padding around your content. The header, when shown, has its own padding.

## API

Present a sheet with `pdsBottomSheet(isPresented:detents:showDragIndicator:showCloseButton:title:onDismiss:content:)`, which applies ``PDSBottomSheetModifier``.

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `isPresented` | `Binding<Bool>` | Required | Shows and hides the sheet |
| `detents` | `[PDSBottomSheetDetent]` | `[.medium, .large]` | The heights the sheet can rest at |
| `showDragIndicator` | `Bool` | `true` | The system drag indicator at the top |
| `showCloseButton` | `Bool` | `false` | A round close button in the header that sets `isPresented` to false |
| `title` | `String?` | `nil` | A title in the header |
| `onDismiss` | `(() -> Void)?` | `nil` | Runs after the sheet is dismissed |
| `content` | `() -> Content` | Required | The sheet's content |

The header is drawn only when `title` is set or `showCloseButton` is true. Without either, the sheet shows your content alone.

``PDSBottomSheetModifier`` takes the same parameters in its initializer, with the last one named `sheetContent`.

## Detents

| Detent | Height |
|---|---|
| `.small` | 25 percent of the available height |
| `.medium` | The system medium detent |
| `.large` | The system large detent |
| `.fraction(CGFloat)` | A fraction of the available height that you choose |
| `.height(CGFloat)` | A fixed height in points |

```swift
.pdsBottomSheet(isPresented: $showActions, detents: [.small]) {
    QuickActions()
}
```

## Accessibility

**VoiceOver.** The sheet is the system's, so focus and dismissal follow system behavior. The close button is labeled "Close". Known gap: the title is plain text and does not have the header trait.

**Dynamic Type.** The title uses `Typography.headline2` and scales with the user's setting. The `.small`, `.fraction`, and `.height` detents do not grow with text. Content that does not scroll can be cut off at large sizes, so put it in a `ScrollView` or include `.large` in `detents`. The close symbol is a fixed size.

**Appearance.** The background is `Colors.backgroundBottomSheet` and the header colors are semantic tokens, each with a light and a dark value.

**Motion.** The file adds no animation of its own. Presentation and dragging are animated by the system.

**Touch target.** The close button is 32 by 32 points, below the 44 point minimum that Apple recommends.

## Tokens used

- Color: `Colors.backgroundBottomSheet`, `textPrimary`, `iconSecondary`, `backgroundSubtle`
- Type: `Typography.headline2`
- Spacing: `Spacing.lg`, `md`
- Icon size: `IconSize.small`
- Shape: `CornerRadius.sheet`

`CornerRadius.sheet` is 28 points and is declared in this component's file as an extension of ``CornerRadius``. The token file also has `CornerRadius.bottomSheet` at 20 points, which this component does not use.

## Topics

### Modifier

- ``PDSBottomSheetModifier``

### Options

- ``PDSBottomSheetDetent``
