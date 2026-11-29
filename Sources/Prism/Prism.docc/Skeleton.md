# Skeleton

Placeholder shapes that pulse while content loads.

@Metadata {
    @TitleHeading("Feedback and status")
}

## Overview

@TabNavigator {
    @Tab("Preview") {
        ![Skeleton placeholders for an avatar row, an image, and lines of text.](skeleton-preview)
    }

    @Tab("Usage") {
        ```swift
        HStack(spacing: Spacing.sm) {
            PDSSkeleton(.circle)
                .frame(width: 40, height: 40)

            PDSSkeletonTextLines(lines: 2)
        }

        PDSSkeleton(.rect(CornerRadius.skeletonLarge))
            .frame(height: 180)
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

``PDSSkeleton`` draws one filled shape. It has no size of its own, so give it a frame that matches the content it stands in for. ``PDSSkeletonTextLines`` draws a stack of text-height bars.

Replace the skeleton with the real view when the data arrives. The component does not manage that swap.

## API

### PDSSkeleton

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `shape` (unlabeled) | ``PDSSkeletonShape`` | `.rect` | The outline of the placeholder |

### PDSSkeletonTextLines

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `lines` | `Int` | `3` | How many bars to draw. Values below 1 are raised to 1 |

Each bar is 12 pt tall with a `CornerRadius.skeletonXSmall` radius, and the bars are `Spacing.xs` apart. Every bar fills the available width except the last, which is 80 pt shorter. With `lines: 1` the single bar is the last one, so it is shortened too.

## Variants

| Shape | Look |
|---|---|
| `.rect(CGFloat)` | A rounded rectangle with the radius you pass |
| `.rect` | A rounded rectangle with `CornerRadius.skeletonMedium` |
| `.circle` | A circle |

The `CornerRadius.skeleton` tokens run from `skeletonXSmall` to `skeletonXLarge` and are meant for the radius argument.

## States

- **Pulsing.** On appear, the opacity moves between 100 and 45 percent. Each direction takes `Motion.deliberateDuration`, 0.5 seconds, with an ease in and out curve, and the loop repeats until the view is removed.
- **Still.** With Reduce Motion on, the shape stays at full opacity.

## Accessibility

**VoiceOver.** Each ``PDSSkeleton`` sets the accessibility label "Loading". ``PDSSkeletonTextLines`` ignores its children and reads as one element labeled "Loading". Wrap a loading layout in one accessibility element if you want it read once.

**Dynamic Type.** There is no text. The bar height in ``PDSSkeletonTextLines`` is a fixed 12 pt.

**Appearance.** The fill is `Colors.backgroundSubtle`, a semantic token with a light and a dark value.

**Motion.** The pulse is a looping animation. The code reads `accessibilityReduceMotion` and skips the pulse when it is on. The check runs once, when the view appears.

## Tokens used

- Color: `Colors.backgroundSubtle`
- Shape: `CornerRadius.skeletonMedium`, `CornerRadius.skeletonXSmall`
- Spacing: `Spacing.xs`
- Motion: `Motion.deliberateDuration`

## Topics

### Views

- ``PDSSkeleton``
- ``PDSSkeletonTextLines``

### Options

- ``PDSSkeletonShape``
