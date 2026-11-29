# Progress

Five indicators for progress: a bar, a ring, labeled steps, a segmented stepper, and a streak count.

@Metadata {
    @TitleHeading("Feedback and status")
}

## Overview

@TabNavigator {
    @Tab("Preview") {
        ![Progress bars in five color variants and three sizes.](progress-preview)
    }

    @Tab("Usage") {
        ```swift
        PDSProgressBar(progress: 0.72, showLabel: true)

        PDSProgressRing(
            progress: 0.6,
            size: .large,
            labelStyle: .fraction(current: 6, total: 10)
        )

        PDSProgressSteps(
            steps: ["Account", "Profile", "Preferences", "Done"],
            currentStep: 1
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

All five views are display only. You pass the current value and the view draws it. ``PDSProgressBar`` is the default choice for a task with a known fraction complete.

Use the bar's indeterminate mode when the amount of work is unknown.

```swift
PDSProgressBar(progress: 0, isIndeterminate: true)
```

## API

### PDSProgressBar

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `progress` | `Double` | required | The filled fraction, from 0.0 to 1.0 |
| `variant` | ``PDSProgressVariant`` | `.accent` | The fill color |
| `size` | ``PDSProgressSize`` | `.medium` | The bar height |
| `showLabel` | `Bool` | `false` | A percentage under the trailing end of the bar |
| `isIndeterminate` | `Bool` | `false` | A moving segment in place of the fill. Hides the label |

The fill width is clamped to the track. Pass a `progress` from 0 to 1.

### PDSProgressRing

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `progress` | `Double` | required | The filled fraction, from 0.0 to 1.0 |
| `variant` | ``PDSProgressVariant`` | `.accent` | The stroke color |
| `size` | ``PDSRingSize`` | `.medium` | Diameter, stroke width, and label style |
| `showLabel` | `Bool` | `true` | Text in the center of the ring |
| `labelStyle` | ``PDSRingLabelStyle`` | `.percentage` | What the center text says |

``PDSRingLabelStyle`` has three cases. `.percentage` shows the progress as a whole percent, such as "72%". `.fraction(current:total:)` shows the current count, with "of" and the total on a second line. `.custom(String)` shows the string you pass.

### PDSProgressSteps

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `steps` | `[String]` | required | One label per step |
| `currentStep` | `Int` | required | The index of the current step, starting at 0 |
| `variant` | ``PDSProgressVariant`` | `.accent` | The color of completed and current steps |
| `orientation` | ``PDSStepOrientation`` | `.horizontal` | A row or a column |

`currentStep` is an index into `steps`. Pass `steps.count` to show every step complete.

The `.vertical` orientation draws a 2 pt connector line under each step except the last. The `.horizontal` orientation draws no connector lines and limits each label to one line.

### PDSProgressStepper

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `totalSections` | `Int` | `4` | How many segments to draw. Values below 1 are raised to 1 |
| `completedSections` | `Int` | required | How many segments are filled, counted from the leading edge |
| `variant` | ``PDSProgressVariant`` | `.accent` | The fill color |
| `spacing` | `CGFloat` | `4` | The gap between segments |
| `height` | `CGFloat` | `4` | The segment height |

The corner radius is always half of `height`. The public `cornerRadius` property is not an initializer parameter.

### PDSStreakIndicator

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `count` | `Int` | required | The number of days |
| `style` | ``PDSStreakStyle`` | `.flame` | The icon |
| `size` | ``PDSStreakSize`` | `.medium` | Icon size, type style, and padding |
| `isActive` | `Bool` | `true` | Active or inactive colors |

``PDSStreakStyle`` has four cases. `.flame`, `.lightning`, and `.star` each draw an emoji. `.calendar` draws the `calendar` SF Symbol.

## Variants

``PDSProgressVariant`` sets the color for the bar, ring, steps, and stepper.

| Variant | Color |
|---|---|
| `.accent` | `Colors.accent` |
| `.positive` | `Colors.positive` |
| `.warning` | `Colors.warning` |
| `.negative` | `Colors.negative` |
| `.neutral` | `Colors.gray500` |

## Sizes

Bar, ``PDSProgressSize``:

| Size | Height |
|---|---|
| `.small` | 4 pt |
| `.medium` | 8 pt |
| `.large` | 12 pt |

Ring, ``PDSRingSize``:

| Size | Diameter | Stroke | Label style |
|---|---|---|---|
| `.small` | 48 pt | 4 pt | `Typography.caption1` |
| `.medium` | 80 pt | 6 pt | `Typography.headline4Emphasized` |
| `.large` | 120 pt | 8 pt | `Typography.headline3Emphasized` |
| `.xLarge` | 160 pt | 10 pt | `Typography.headline2Emphasized` |

Streak, ``PDSStreakSize``:

| Size | Icon | Count style | Padding | Corner radius |
|---|---|---|---|---|
| `.small` | 16 pt | `Typography.headline4Emphasized` | 8 pt | 8 pt |
| `.medium` | 24 pt | `Typography.headline3Emphasized` | 12 pt | 12 pt |
| `.large` | 32 pt | `Typography.headline2Emphasized` | 16 pt | 16 pt |

The `.small` streak shows the count only. The other sizes add "day" or "days" under it.

## States

- **Determinate.** The bar fill and the ring stroke follow `progress`. A change animates with `Motion.progress` on the bar and `Motion.springGentle` on the ring.
- **Indeterminate.** Bar only. A segment 30 percent of the track wide moves back and forth, one second in each direction.
- **Step states.** Completed steps are filled with the variant color and show a checkmark. The current step is filled and shows its number. Later steps use `Colors.backgroundSubtle` with a gray number and a gray label. In the vertical layout the current label is also emphasized.
- **Streak inactive.** `isActive: false` dims the icon to 50 percent, turns the count gray, and swaps the tinted background for `Colors.backgroundSubtle`.

## Accessibility

**VoiceOver.** Every view in this file ignores its children and reads as one element with a label and a value.

| View | Label | Value |
|---|---|---|
| ``PDSProgressBar`` | "Progress" | "72 percent", or "Loading" when indeterminate |
| ``PDSProgressRing`` | "Progress" | "72 percent complete", "6 of 10", or the custom string |
| ``PDSProgressSteps`` | "Progress steps" | "Step 2 of 4: Profile" |
| ``PDSProgressStepper`` | "Progress" | "2 of 4 sections complete" |
| ``PDSStreakIndicator`` | "14 day fire streak" | "Active" or "Inactive" |

The label "Progress" is fixed. The ring value follows `labelStyle` even when `showLabel` is false.

**Dynamic Type.** All text uses `Typography` styles and scales. The ring diameter, the 28 pt step circles, and the streak emoji and icon are fixed sizes. Horizontal step labels are limited to one line.

**Appearance.** The accent, positive, warning, and negative variants, the track, and the main text use semantic tokens. `.neutral` uses `Colors.gray500`, and upcoming steps and the inactive streak use `Colors.gray400`, in both appearances. The step number and checkmark are white.

**Motion.** The indeterminate bar loops. The code reads `accessibilityReduceMotion`, and when it is on the segment rests in the middle of the track and does not move. The determinate bar and the ring animate value changes with a spring. The steps, stepper, and streak have no animation.

## Tokens used

- Color: `Colors.accent`, `Colors.positive`, `Colors.warning`, `Colors.negative`, `Colors.backgroundSubtle`, `Colors.textPrimary`, `Colors.textSecondary`, `Colors.gray400`, `Colors.gray500`
- Type: `Typography.caption1`, `Typography.caption2`, `Typography.body4`, `Typography.headline2Emphasized`, `Typography.headline3Emphasized`, `Typography.headline4Emphasized`
- Spacing: `Spacing.xxxs`, `Spacing.xxs`, `Spacing.xs`, `Spacing.sm`, `Spacing.md`
- Icon size: `IconSize.xSmall`
- Motion: `Motion.progress`, `Motion.springGentle`, `Motion.loopDuration`

Bar heights, ring dimensions, step circle size, and the streak padding and radii are set in the component file.

## Topics

### Views

- ``PDSProgressBar``
- ``PDSProgressRing``
- ``PDSProgressSteps``
- ``PDSProgressStepper``
- ``PDSStreakIndicator``

### Options

- ``PDSProgressVariant``
- ``PDSProgressSize``
- ``PDSRingSize``
- ``PDSRingLabelStyle``
- ``PDSStepOrientation``
- ``PDSStreakStyle``
- ``PDSStreakSize``
