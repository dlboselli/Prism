# Post Header

The author row at the top of a post, in a standard and a compact layout.

@Metadata {
    @TitleHeading("Content")
}

## Overview

@TabNavigator {
    @Tab("Preview") {
        ![Post headers with an avatar, a name, and a time, and a compact variant.](postheader-preview)
    }

    @Tab("Usage") {
        ```swift
        PDSPostHeader(
            authorName: "Jane Smith",
            authorInitials: "JS",
            subtitle: "is at San Francisco, CA",
            timestamp: "5h",
            privacy: .friends,
            isVerified: true,
            onAuthorTap: { showProfile() },
            onMoreTap: { showMenu() }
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

``PDSPostHeader`` shows an avatar, the author name, an optional subtitle, a timestamp line, and optional more and close buttons. ``PDSPostHeaderCompact`` is a single line with a small avatar, the name, and the timestamp.

The header does not format dates. Pass `timestamp` as the text you want shown. The standard header adds its own padding, `Spacing.md` on the sides and `Spacing.sm` above and below. The compact header adds none.

## API

### PDSPostHeader

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `authorName` | `String` | required | The name beside the avatar |
| `authorURL` | `URL?` | `nil` | A remote avatar image |
| `authorInitials` | `String?` | `nil` | The avatar fallback. When nil, the first two characters of `authorName` are used |
| `subtitle` | `String?` | `nil` | One line under the name, such as a location |
| `timestamp` | `String` | required | The time text on the last line |
| `privacy` | ``PDSPostPrivacy``? | `nil` | An audience icon after the timestamp |
| `isVerified` | `Bool` | `false` | A verified seal after the name |
| `isSponsored` | `Bool` | `false` | The word "Sponsored" after the timestamp |
| `onAuthorTap` | `(() -> Void)?` | `nil` | Called when the avatar or the name is tapped |
| `onMoreTap` | `(() -> Void)?` | `nil` | Shows an ellipsis button when set |
| `onCloseTap` | `(() -> Void)?` | `nil` | Shows a close button when set |

`isSponsored` adds its label after `timestamp`. It does not replace it, so passing "Sponsored" as the timestamp shows the word twice.

### PDSPostHeaderCompact

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `authorName` | `String` | required | The name beside the avatar |
| `authorURL` | `URL?` | `nil` | A remote avatar image |
| `authorInitials` | `String?` | `nil` | The avatar fallback. When nil, the first two characters of `authorName` are used |
| `timestamp` | `String` | required | The time text after the name |
| `isVerified` | `Bool` | `false` | A verified seal after the name |
| `onAuthorTap` | `(() -> Void)?` | `nil` | Called when the avatar or the name is tapped |

The compact header has no subtitle, privacy icon, sponsored label, or action buttons.

## Variants

The `privacy` parameter takes a ``PDSPostPrivacy`` case. Each case maps to one SF Symbol through its `icon` property.

| Case | Symbol |
|---|---|
| `.public` | `globe` |
| `.friends` | `person.2.fill` |
| `.friendsExcept` | `person.2.fill` |
| `.specificFriends` | `person.fill` |
| `.onlyMe` | `lock.fill` |
| `.custom` | `gearshape.fill` |

`.friends` and `.friendsExcept` use the same symbol, so the two look identical.

The two layouts differ in size.

| Layout | Avatar | Name style | Lines |
|---|---|---|---|
| ``PDSPostHeader`` | 40 pt | `Typography.headline4` | Up to three |
| ``PDSPostHeaderCompact`` | 32 pt | `Typography.button3` | One |

## Accessibility

**VoiceOver.** The more button is labeled "More options" and the close button is labeled "Hide post". Each other piece is read as its own element.

**Dynamic Type.** The name, subtitle, timestamp, and sponsored label use `Typography` styles and scale. Symbols are set with fixed point sizes and do not scale. No fixed height surrounds the text. The subtitle is limited to one line. The row is a single horizontal stack and does not change layout at larger text sizes.

**Appearance.** Text and icon colors are semantic tokens. The checkmark inside the verified seal is white on `Colors.accent`.

**Motion.** There is no animation.

**Touch target.** The more and close buttons are 36 by 36 pt.

## Tokens used

- Color: `Colors.textPrimary`, `Colors.textSecondary`, `Colors.iconSecondary`, `Colors.accent`
- Type: `Typography.headline4`, `Typography.button3`, `Typography.caption2`
- Spacing: `Spacing.xxs`, `Spacing.xs`, `Spacing.sm`, `Spacing.md`
- Icon size: `IconSize.xxSmall`, `IconSize.xSmall`, `IconSize.small`, `IconSize.medium`

## Topics

### Views

- ``PDSPostHeader``
- ``PDSPostHeaderCompact``

### Options

- ``PDSPostPrivacy``
