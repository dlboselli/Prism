# Profile Header

The top of a profile page, with an avatar, stats, name, username, bio, and up to two actions.

@Metadata {
    @TitleHeading("Content")
}

## Overview

@TabNavigator {
    @Tab("Preview") {
        ![A profile header with an avatar, three stats, a name, a bio, and follow and message buttons.](profileheader-preview)
    }

    @Tab("Usage") {
        ```swift
        PDSProfileHeader(
            name: "Sarah Chen",
            username: "sarahchen",
            bio: "Product designer. Coffee enthusiast.",
            isVerified: true,
            stats: [
                (value: "48", label: "Posts"),
                (value: "12.5K", label: "Followers"),
                (value: "892", label: "Following")
            ],
            primaryActionTitle: "Follow",
            secondaryActionTitle: "Message",
            onPrimaryAction: { follow() },
            onSecondaryAction: { message() }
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

``PDSProfileHeader`` stacks three rows. The first holds an 80 pt avatar and a row of stat tiles. The second holds the name, the username, and the bio. The third holds the action buttons.

Pass `username` without the "@". The header adds it. Stat values are strings, so format the numbers before you pass them. The header adds `Spacing.md` of padding on every side.

## API

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `name` | `String` | required | The display name |
| `username` | `String` | required | The handle, shown with a leading "@" |
| `initials` | `String?` | `nil` | The avatar text when there is no image. When nil, the first two characters of `name` are used |
| `image` | `String?` | `nil` | The name of an image asset for the avatar |
| `bio` | `String?` | `nil` | Text under the username. It wraps to as many lines as it needs |
| `isVerified` | `Bool` | `false` | A verified seal after the name |
| `stats` | `[(value: String, label: String)]` | `[]` | One ``PDSStatTile`` per entry, sharing the width beside the avatar equally |
| `primaryActionTitle` | `String?` | `nil` | Shows a primary button with this title |
| `secondaryActionTitle` | `String?` | `nil` | Shows a secondary button with this title |
| `onPrimaryAction` | `(() -> Void)?` | `nil` | Called when the primary button is tapped |
| `onSecondaryAction` | `(() -> Void)?` | `nil` | Called when the secondary button is tapped |

A button appears when its title is set, so pass its closure together with the title. The action row is left out when both titles are nil.

Both buttons use `pdsButton(variant:size:width:)` at the `.small` size and `.fullWidth`, so two buttons split the row evenly. See <doc:Button>.

## Accessibility

**VoiceOver.** The verified seal is labeled "Verified". Each stat tile reads as one element, value then label, such as "48 Posts". That grouping comes from ``PDSStatTile``. The action buttons are system buttons and read their titles.

**Dynamic Type.** The name, username, and bio use `Typography` styles and scale. The bio grows vertically and is never truncated. The avatar and the seal have fixed sizes. The stat row sits beside the avatar at every text size and does not move below it.

**Appearance.** Text colors are semantic tokens. The checkmark inside the verified seal is white on `Colors.accent`.

**Motion.** The header has no animation of its own. The buttons use the press feedback described in <doc:Button>.

**Touch target.** The action buttons use the small button size, which has a 28 pt minimum height.

## Tokens used

- Color: `Colors.textPrimary`, `Colors.textSecondary`, `Colors.accent`
- Type: `Typography.headline3Emphasized`, `Typography.caption1`, `Typography.body3`
- Spacing: `Spacing.xxxs`, `Spacing.xxs`, `Spacing.xxsPlus`, `Spacing.xs`, `Spacing.md`, `Spacing.mdPlus`
- Icon size: `IconSize.small`

## Topics

### Views

- ``PDSProfileHeader``
