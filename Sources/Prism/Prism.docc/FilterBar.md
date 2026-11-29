# Filter Bar

A horizontally scrolling row of chips where one chip is selected at a time.

@Metadata {
    @TitleHeading("Actions")
}

## Overview

@TabNavigator {
    @Tab("Preview") {
        ![A row of filter chips with All selected.](filterbar-preview)
    }

    @Tab("Usage") {
        ```swift
        @State private var filter = "all"

        PDSFilterBar(
            items: [
                PDSFilterItem(id: "all", title: "All"),
                PDSFilterItem(id: "places", title: "Places", icon: "mappin"),
                PDSFilterItem(id: "people", title: "People", icon: "person")
            ],
            selection: $filter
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

``PDSFilterBar`` takes a list of ``PDSFilterItem`` values and a binding to the selected item's `id`. Each item becomes a `Button` styled with `pdsActionChip(isSelected:icon:context:)`.

The bar adds `Spacing.md` of horizontal padding inside the scroll view, so place it edge to edge and let the chips scroll under the screen edges.

## API

### PDSFilterBar

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `items` | `[PDSFilterItem]` | Required | The chips, in display order |
| `selection` | `Binding<String>` | Required | The `id` of the selected item |

### PDSFilterItem

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `id` | `String` | Required | The value written to `selection` |
| `title` | `String` | Required | The chip label |
| `icon` | `String?` | `nil` | An SF Symbol name shown before the label |

## States

- **Selected.** The chip whose `id` equals `selection` uses the selected chip colors. Tapping a chip writes its `id` to the binding.
- **Unselected.** Every other chip. If `selection` matches no item, no chip is selected.
- **Pressed.** Comes from the chip style: a pressed color and a scale to 96 percent.

Selection is single and cannot be cleared from the bar. Tapping the selected chip writes the same `id` again. There is no disabled state.

## Accessibility

**VoiceOver.** The bar is a container with the label "Filters", which is a fixed English string. Each chip is a `Button` and reads as its title followed by "button". The selected chip has the selected trait.

**Dynamic Type.** Chip labels use `Typography.button3` through the chip style and scale with the user's setting. The bar has no fixed height and scrolls horizontally, so larger text is not clipped.

**Appearance.** The bar sets no colors itself. Chip colors are semantic tokens from the chip style.

**Motion.** A selection change runs inside `withAnimation(Motion.springSnappy)`. The chip press uses `Motion.quick`. The visible change is a color change and a small scale.

**Touch target.** A chip is about 32 points tall at the default text size.

## Tokens used

- Spacing: `Spacing.xs`, `Spacing.md`
- Motion: `Motion.springSnappy`

Chip colors, type, and shape come from the action chip style.

## Topics

### View

- ``PDSFilterBar``

### Data

- ``PDSFilterItem``
