# Stat Tile

A value and a label shown together, as a plain pair or inside a card.

## Overview

A stat tile shows one number or short value above a caption. Use the plain style in a row of profile stats and the card style in a grid of metrics.

```swift
HStack(spacing: Spacing.xl) {
    PDSStatTile(value: "48", label: "Posts")
    PDSStatTile(value: "12.5K", label: "Followers")
}

PDSStatTile(value: "1.2M", label: "Impressions", style: .card)
```

The tile does not format numbers. Pass `value` as the string you want shown.

## API

Create a tile with `PDSStatTile(value:label:style:onTap:)`.

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `value` | `String` | Required | The large text on the first line |
| `label` | `String` | Required | The caption under the value |
| `style` | ``PDSStatTileStyle`` | `.plain` | Plain pair or card frame |
| `onTap` | `(() -> Void)?` | `nil` | When set, the tile is wrapped in a `Button` that runs this closure |

## Variants

| Style | Layout | Value type style | Use it for |
|---|---|---|---|
| `.plain` | Centered, no background, hugs its content | `Typography.headline3Emphasized`, 17 pt | Stat rows in a profile header |
| `.card` | Leading aligned, `Spacing.md` padding, fills the available width, muted card background | `Typography.headline1Emphasized`, 24 pt | Metric grids and dashboards |

The label uses `Typography.caption1` in `Colors.textSecondary` in both styles.

## States

- **Static.** With no `onTap`, the tile is plain content.
- **Tappable.** With `onTap`, the tile is a `Button` with the system plain button style. Prism adds no pressed color or scale of its own.

There is no disabled, loading, or empty state.

## Accessibility

**VoiceOver.** The tile is one element. Its children are ignored and the label is the value followed by the label text, for example "48 Posts". Known gap: when `onTap` is set, the code does not add the button trait back after ignoring the children, so VoiceOver does not announce the tile as a button. Abbreviated values such as "12.5K" are read as written.

**Dynamic Type.** Both lines use Typography styles that are anchored to system text styles, so they scale. There are no fixed heights or line limits.

**Appearance.** Text and the card background are semantic tokens with light and dark values.

**Motion.** None.

**Touch target.** A plain tile is about 38 points tall at the default text size. A tappable plain tile is below the 44 point minimum that Apple recommends unless the layout around it adds space.

## Tokens used

- Color: `Colors.textPrimary`, `Colors.textSecondary`, `Colors.backgroundCardMuted`
- Type: `Typography.headline3Emphasized`, `Typography.headline1Emphasized`, `Typography.caption1`
- Spacing: `Spacing.xxxs`, `Spacing.xxs`, `Spacing.md`
- Shape: `CornerRadius.card`

## Topics

### View

- ``PDSStatTile``

### Options

- ``PDSStatTileStyle``
