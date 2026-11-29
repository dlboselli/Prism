# Charts

A stat card, a sparkline, and bar, line, and donut charts drawn with SwiftUI shapes.

@Metadata {
    @TitleHeading("Content")
}

## Overview

@TabNavigator {
    @Tab("Preview") {
        ![Stat cards showing steps and completion, and followers and expenses with trends.](charts-preview)
    }

    @Tab("Usage") {
        ```swift
        PDSStatCard(
            value: "2,847",
            label: "Followers",
            trend: .up(0.12)
        )

        PDSBarChart(data: [
            PDSBarChartData(label: "Mon", value: 120),
            PDSBarChartData(label: "Tue", value: 180),
            PDSBarChartData(label: "Wed", value: 95)
        ])
        .frame(height: 200)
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

The charts file has five views. Each one takes its data in the initializer and draws it once. They are static: there is no selection, no tooltip, and no value axis. They do not use Swift Charts.

The sparkline, the vertical bar chart, and the line chart fill the space they are given, so set a height with `frame(height:)`. The donut chart takes its own `size`.

## API

### Stat card

``PDSStatCard`` shows one value with a label, and either a trend or a sparkline under it.

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `value` | `String` | Required | The metric, already formatted |
| `label` | `String` | Required | What the metric is |
| `trend` | ``PDSStatTrend``? | `nil` | An arrow and a percentage |
| `sparklineData` | `[Double]?` | `nil` | A sparkline, shown only when `trend` is `nil` |
| `variant` | ``PDSStatVariant`` | `.default` | The value color and the sparkline color |
| `size` | ``PDSStatSize`` | `.medium` | Type styles, padding, and sparkline height |

Build a trend with `PDSStatTrend.up(_:isGood:)` or `PDSStatTrend.down(_:isGood:)`. The value is a fraction, so `0.12` shows as "12%". The direction sets the arrow. `isGood` sets the color, `Colors.positive` or `Colors.negative`, and defaults to `true` for up and `false` for down.

### Sparkline

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `data` | `[Double]` | Required | The points, scaled to the view's height |
| `variant` | ``PDSSparklineVariant`` | `.neutral` | The line color |
| `showGradient` | `Bool` | `true` | A fading fill under the line |

### Bar chart

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `data` | `[PDSBarChartData]` | Required | One bar per item |
| `orientation` | ``PDSBarOrientation`` | `.vertical` | `.vertical` or `.horizontal` bars |
| `showLabels` | `Bool` | `true` | Each item's label |
| `showValues` | `Bool` | `true` | Each item's value |
| `barSpacing` | `CGFloat` | `8` | The gap between bars |
| `cornerRadius` | `CGFloat` | `4` | The corner radius of each bar |

``PDSBarChartData`` is `init(label:value:color:)`. `color` defaults to `nil`, which draws the bar in `Colors.accent`. Values of 1,000 or more are shown in thousands, such as "4.5k".

### Line chart

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `data` | `[PDSLineChartData]` | Required | The points, in order |
| `showPoints` | `Bool` | `true` | A dot at each point |
| `showGrid` | `Bool` | `true` | Four horizontal grid lines |
| `showLabels` | `Bool` | `true` | Labels for the first, middle, and last points |
| `lineWidth` | `CGFloat` | `2` | The line thickness |
| `pointSize` | `CGFloat` | `6` | The diameter of each dot |
| `variant` | ``PDSSparklineVariant`` | `.accent` | The line, dot, and fill color |

``PDSLineChartData`` is `init(label:value:)`.

### Donut chart

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `data` | `[PDSDonutChartData]` | Required | One segment per item, sized by its share of the total |
| `size` | `CGFloat` | `120` | The width and height of the frame |
| `strokeWidth` | `CGFloat` | `24` | The thickness of the ring |
| `showCenter` | `Bool` | `true` | Whether the center text is drawn |
| `centerLabel` | `String?` | `nil` | The smaller line in the center |
| `centerValue` | `String?` | `nil` | The larger line in the center |

``PDSDonutChartData`` is `init(label:value:color:)`. Every segment needs a color. The chart has no legend, so build one beside it.

## Variants

| ``PDSStatVariant`` | Value color | ``PDSSparklineVariant`` | Line color |
|---|---|---|---|
| `.default` | `Colors.textPrimary` | `.neutral` | `Colors.gray500` |
| `.accent` | `Colors.accent` | `.accent` | `Colors.accent` |
| `.positive` | `Colors.positive` | `.positive` | `Colors.positive` |
| `.warning` | `Colors.warning` | `.warning` | `Colors.warning` |
| `.negative` | `Colors.negative` | `.negative` | `Colors.negative` |

A stat card passes the matching sparkline variant to its sparkline.

## Sizes

``PDSStatSize`` applies to the stat card.

| Size | Value style | Label style | Padding | Sparkline height |
|---|---|---|---|---|
| `.small` | `Typography.headline4Emphasized`, 15 pt | `Typography.caption2`, 12 pt | 12 pt | 20 pt |
| `.medium` | `Typography.headline2Emphasized`, 20 pt | `Typography.caption1`, 13 pt | 16 pt | 32 pt |
| `.large` | `Typography.headline1Emphasized`, 24 pt | `Typography.body3`, 15 pt | 20 pt | 40 pt |

## States

- **Empty.** A sparkline or line chart with fewer than two points draws no line. A bar chart with no data draws nothing. There is no placeholder or loading state.
- **Zero totals.** Pass data with at least one value above zero.
- **Small ranges.** The line chart treats a range smaller than 1 as 1. Data such as 0.2 to 0.8 is drawn flatter than it is, so scale fractional data before passing it in.

## Accessibility

**VoiceOver.** Each view is a single element with a generated label, and its children are ignored.

- Stat card: label, value, and trend, such as "Followers: 2,847, up 12%, positive change".
- Sparkline: "Sparkline trend:" followed by "trending up", "trending down", "stable", or "no data". It compares the first and last points with a five percent threshold.
- Bar chart: the number of bars and the lowest and highest values.
- Line chart: the number of points, the trend, and the first and last values.
- Donut chart: each segment's label and percentage, then the center text.

The generated labels are fixed English strings.

**Dynamic Type.** All text uses `Typography` styles and scales. Some containers have fixed sizes: the horizontal bar chart has a 60 point label column, a 50 point value column, and 24 point rows; vertical bar labels are limited to one line; the donut's center text sits inside the fixed `size`.

**Appearance.** Most colors are semantic tokens. The neutral sparkline uses `Colors.gray500` and line chart axis labels use `Colors.gray400` in both appearances. A trend shows its direction with an arrow as well as a color.

**Motion.** There is no animation in the file.

## Tokens used

- Color: `Colors.backgroundCard`, `textPrimary`, `textSecondary`, `accent`, `positive`, `warning`, `negative`, `separator`, `gray400`, `gray500`
- Type: `Typography.headline1Emphasized`, `headline2Emphasized`, `headline3Emphasized`, `headline4Emphasized`, `body3`, `caption1`, `caption2`
- Spacing: `Spacing.xxxs`, `xxs`, `xs`, `sm`
- Shape: `CornerRadius.card`
- Icon size: `IconSize.xSmall`

## Topics

### Views

- ``PDSStatCard``
- ``PDSSparkline``
- ``PDSBarChart``
- ``PDSLineChart``
- ``PDSDonutChart``

### Data

- ``PDSStatTrend``
- ``PDSBarChartData``
- ``PDSLineChartData``
- ``PDSDonutChartData``

### Options

- ``PDSStatVariant``
- ``PDSStatSize``
- ``PDSSparklineVariant``
- ``PDSBarOrientation``
